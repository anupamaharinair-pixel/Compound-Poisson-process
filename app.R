 #
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#



library(shiny)
library(stats) # Used for rpois, rexp, and dnorm

# --- Core Simulation Function ---
# X_i is the jump size (Exponential)
# S(t) is the total process sum
simulate_compound_poisson_shiny <- function(lambda, t, gamma, n_simulations) {
  # N(t) ~ Poisson(lambda * t)
  Nt <- rpois(n_simulations, lambda * t)
  St <- rep(0, n_simulations) # Changed to St
  idx_jumps <- which(Nt > 0)
  
  # For simulations where jumps occurred, calculate the sum
  for (i in idx_jumps) {
    # X_i ~ Exponential(gamma), sum is Gamma(N(t)[i], gamma)
    St[i] <- sum(rexp(Nt[i], rate = gamma)) # Changed to St
  }
  return(St) # Changed to St
}

# --- Define UI (User Interface) ---
ui <- fluidPage(
  titlePanel("Compound Poisson-Exponential Process Sensitivity (S(t))"), # Changed to S(t)
  
  sidebarLayout(
    sidebarPanel(
      h4("Simulation Controls"),
      p("Adjust parameters (λ, γ, t) to see the effect on the distribution."),
      
      # Notation change in UI explanation
      p("S(t) = sum(X_i), where N(t) ~ Poisson(λt) and X_i ~ Exp(γ)"), 
      
      # 1. Time Input (t)
      sliderInput("t_val", "Time Horizon (t):", min = 10, max = 10000, value = 10, step = 10),
      
      # 2. Poisson Rate Input (λ)
      sliderInput("lambda", "Poisson Rate (λ):", min = 0.5, max = 5, value = 1.5, step = 0.1),
      
      # 3. Exponential Rate Input (γ)
      sliderInput("gamma", "Exponential Rate (γ):", min = 0.5, max = 5, value = 3, step = 0.1),
      
      # 4. Simulation Count
      numericInput("n_sim", "Number of Simulations:", value = 10000, min = 100, max = 100000, step = 5000),
      
      hr(), 
      
      # Dynamic Analytical Output
      h4("Analytical Results"),
      uiOutput("parameter_effects")
    ),
    
    mainPanel(
      # Tabset Panel
      tabsetPanel(
        tabPanel("Distribution Plot", 
                 plotOutput("histPlot")
        ),
        tabPanel("Parameter Effects & Analysis", 
                 uiOutput("parameter_effects_analysis") # Renamed output ID to avoid conflict
        )
      )
    )
  )
)

# --- Define Server Logic ---
server <- function(input, output) {
  
  # Reactive block: runs simulation only when input values change
  simulated_data <- reactive({
    req(input$lambda, input$t_val, input$gamma, input$n_sim)
    
    # Run the simulation function (returns S(t) data)
    data <- simulate_compound_poisson_shiny(
      lambda = input$lambda, 
      t = input$t_val, 
      gamma = input$gamma, 
      n_simulations = input$n_sim
    )
    return(data)
  })
  
  # *** Output for "Parameter Effects & Analysis" Tab ***
  output$parameter_effects_analysis <- renderUI({ # Renamed output ID
    # Calculate moments
    mu <- (input$lambda * input$t_val) / input$gamma
    var_st <- (2 * input$lambda * input$t_val) / (input$gamma^2)
    
    tagList(
      h3("Analytical Formulas & Live Values"),
      
      # Process Definition
      HTML("<b>1. Process Definition:</b>"),
      withMathJax(
        # Notation change: S_t = sum(X_i)
        helpText("$$S_t = \\sum_{i=1}^{N_t} X_i \\quad \\text{where } N_t \\sim Poisson(\\lambda t), X_i \\sim Exp(\\gamma)$$") 
      ),
      
      hr(),
      
      # Mean Formula and Value
      HTML("<b>2. Expected Value E[S(t)]:</b>"),
      withMathJax(
        helpText(paste0("$$\\frac{\\lambda t}{\\gamma} = \\frac{", 
                        input$lambda, " \\times ", input$t_val, "}{", input$gamma, "} = \\mathbf{", 
                        round(mu, 4), "}$$"))
      ),
      
      # Variance Formula and Value
      HTML("<b>3. Variance Var[S(t)]:</b>"), # Changed to S(t)
      withMathJax(
        helpText(paste0("$$\\frac{2\\lambda t}{\\gamma^2} = \\frac{2 \\times ", 
                        input$lambda, " \\times ", input$t_val, "}{", input$gamma, "^2} = \\mathbf{", 
                        round(var_st, 4), "}$$")) # var_st variable
      ),
      
      hr(),
      
      # Qualitative Parameter Impact Summary
      h3("Qualitative Impact Summary"),
      tags$ul(
        tags$li(HTML("Increasing <b>λ</b> or <b>t</b> increases the <b>Mean and Variance</b> (More Jumps/Time).")),
        tags$li(HTML("Increasing <b>γ</b> decreases the <b>Mean and Variance</b> (Smaller Jump Sizes, since $E[X_i] = 1/\\gamma$).")), # Changed Y_i to X_i reference
        tags$li(HTML("Increasing <b>t</b> drastically improves the <b>Normal Approximation (CLT)</b>."))
      )
    )
  })
  
  # Render the plot output
  output$histPlot <- renderPlot({
    data <- simulated_data() # Data is now S(t) values
    
    # Calculate moments 
    mu <- (input$lambda * input$t_val) / input$gamma
    sigma <- sqrt((2 * input$lambda * input$t_val) / (input$gamma^2))
    
    # Plot Histogram
    hist(
      data, 
      breaks = 50, 
      freq = FALSE, # Plot density
      main = paste0("S(t) Distribution (λ=", input$lambda, ", γ=", input$gamma, ", t=", input$t_val, ")"), # Changed to S(t)
      xlab = expression(S[t]), # Changed to S[t]
      ylab = "Density",
      col = "lightblue",
      border = "gray"
    )
    
    # Overlay the Normal PDF
    curve(
      dnorm(x, mean = mu, sd = sigma), 
      add = TRUE, 
      col = "red", 
      lwd = 2
    )
    
    # Simple legend
    legend("topright", 
           legend = c("Simulated PDF", "Normal Approx."),
           col = c("lightblue", "red"),
           lty = c(1, 1),
           lwd = c(1, 2),
           bty = "n")
  })
}

# --- Run the application (This line must be uncommented for deployment) ---
shinyApp(ui = ui, server = server)