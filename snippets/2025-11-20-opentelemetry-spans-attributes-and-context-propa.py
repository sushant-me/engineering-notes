# OpenTelemetry: spans, attributes and context propagation (2025-11-20)

from opentelemetry import trace
tracer = trace.get_tracer(__name__)

with tracer.start_as_current_span("charge_card") as span:
    span.set_attribute("payment.provider", "stripe")
    span.set_attribute("payment.amount_cents", amount)
    try:
        charge(amount)
    except Exception as exc:
        span.record_exception(exc)
        span.set_status(trace.StatusCode.ERROR)
        raise
