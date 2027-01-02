# NeoCore built-in APIs

190 declarations · [Usage](../NeoCore/README.md) · [Engine APIs](NeoEngine.md)

Call instance members on a value of the named type. `T` is the element, `K` the key, `V` the mapped value and `Self` the receiver type. `array` includes `array32`. `(optional)` marks an argument you can omit. `=` gives the default. Pass writable output arguments with `out`. `...` accepts additional arguments.

[global (1)](#global) · [string (15)](#string) · [list (15)](#list) · [array (10)](#array) · [map (10)](#map) · [set (10)](#set) · [TimeSpan (7)](#timespan) · [Stopwatch (9)](#stopwatch) · [AsyncRequest (6)](#asyncrequest) · [math (65)](#math) · [system (26)](#system) · [coroutine (4)](#coroutine) · [jobs (1)](#jobs) · [JobPool (11)](#jobpool)

## global

| Declaration | Behavior |
|---|---|
| `void print(scalar value, scalar suffix (optional))` | Prints a value. An optional suffix replaces the console newline and is appended without a separator. Host log handlers receive one message per call. |

## string

| Declaration | Behavior |
|---|---|
| `int string.len()` | Counts Unicode code points, including embedded zeros. |
| `string string.sub(int start, int count = 2147483647)` | Returns up to count Unicode code points from a zero-based start. The start is clamped to the string. Omit count to read to the end. |
| `int string.codepoint(int index = 0)` | Returns the Unicode code point at a zero-based index, or -1 if unavailable. |
| `int string.find(string text, int start = 0)` | Finds text at or after start and returns its zero-based code point index in the original string, or -1. A negative start means zero. An empty text matches at start through the end of the string. |
| `string string.upper()` | Converts ASCII letters to uppercase and preserves all other characters. |
| `string string.lower()` | Converts ASCII letters to lowercase and preserves all other characters. |
| `string string.trim()` | Removes whitespace from both ends. |
| `string string.ltrim()` | Removes leading whitespace. |
| `string string.rtrim()` | Removes trailing whitespace. |
| `string string.replace(string from, string to)` | Replaces the first literal occurrence and returns the resulting string. |
| `string string.replaceAll(string from, string to)` | Replaces every literal occurrence and returns the resulting string. |
| `list<string> string.split(string separator)` | Splits the string at each occurrence of a nonempty literal separator. |
| `bool string.regex_match(string pattern, bool ignoreCase = false)` | Tests whether the PCRE2 pattern matches the entire string. Patterns accept \x{...} and \uHHHH code points. Set ignoreCase to true for case-insensitive matching. |
| `list<string> string.regex_search(string pattern, bool ignoreCase = false)` | Finds the first PCRE2 match. Element 0 holds the match, followed by captures. Returns null if no match is found. |
| `string string.regex_replace(string pattern, string replacement, bool ignoreCase = false)` | Replaces PCRE2 matches and returns the resulting text. Set ignoreCase to true for case-insensitive matching. |

## list

| Declaration | Behavior |
|---|---|
| `int list.len()` | Returns the number of elements. |
| `void list.resize(int size, T fill (optional))` | Changes the length, discarding excess elements or filling new ones with the supplied value or the type default. |
| `void list.clear()` | Removes every element from this list. |
| `Self list.clone()` | Returns a separate list. Nested collections still refer to the same objects. |
| `Self list.concat(Self other)` | Returns a new list with the other list appended. Both inputs stay unchanged. |
| `void list.reserve(int capacity)` | Allocates space for at least this many elements without changing the length. |
| `void list.append(T value, int index (optional))` | Adds a value at the end, or inserts it before the given zero-based index. |
| `void list.insert(int index, T value)` | Inserts a value at a zero-based index and shifts later elements right. |
| `T list.remove(int index)` | Removes and returns the element at a zero-based index, preserving the remaining order. |
| `T list.remove_swap(int index)` | Removes and returns the indexed element, moving the last element into its place. |
| `T list.pop()` | Removes and returns the last element. The list must be nonempty. |
| `void list.swap(int first, int second)` | Exchanges two elements in place. Both zero-based indices must be valid. Equal indices leave the list unchanged. Swapping different indices invalidates active iteration. |
| `int list.find(T value)` | Returns the first matching zero-based index, or -1 if absent. Struct elements are unsupported. Collection elements are unsupported. |
| `bool list.contains(T value)` | Tests whether any element equals the value. Struct elements are unsupported. Collection elements are unsupported. |
| `void list.sort(fn(T, T) -> bool comparator)` | Sorts the list in place. The comparator must return true when its first argument should come first. Struct elements are unsupported. |

## array

| Declaration | Behavior |
|---|---|
| `int array.len()` | Returns the number of elements. |
| `void array.resize(int size)` | Changes the array length, preserving elements that still fit. |
| `void array.clear()` | Removes every element from this array. |
| `Self array.clone()` | Returns an independent copy with the same element type and storage width. |
| `void array.copy_from(Self source, int sourceStart, int destinationStart, int count)` | Overwrites an existing range with count elements of the same array type. Offsets are zero-based element indices. Both ranges must fit and may overlap. |
| `void array.reserve(int capacity)` | Allocates space for at least this many elements without changing the length. |
| `void array.append(T value)` | Adds one element at the end and increases the length by one. |
| `void array.fill(T value)` | Sets every existing element to the supplied value. Struct elements are unsupported. |
| `int array.find(T value)` | Returns the first matching zero-based index, or -1 if absent. Struct elements are unsupported. |
| `bool array.contains(T value)` | Tests whether any element equals the value. Struct elements are unsupported. |

## map

| Declaration | Behavior |
|---|---|
| `int map.len()` | Returns the number of key-value pairs. |
| `void map.clear()` | Removes every key-value pair from this map. |
| `Self map.clone()` | Returns a separate map. Nested collections remain shared. |
| `void map.reserve(int capacity)` | Reserves space for key-value pairs without changing the entry count. |
| `bool map.contains(K key)` | Tests whether the key exists, even if its value is null. |
| `bool map.try_get(K key, out V value)` | Looks up the key once and writes the stored value on success. A missing key returns false and leaves the output unchanged. A stored null counts as a hit. |
| `bool map.remove(K key)` | Removes the entry and returns true if the key existed. |
| `list<K> map.keys()` | Returns the keys as a new list in iteration order. |
| `list<V> map.values()` | Returns the values as a new list in iteration order. |
| `void map.sort(fn(V, V) -> bool comparator)` | Sorts values and reassigns them to existing keys in iteration order. A key can receive a different value. Struct elements are unsupported. |

## set

| Declaration | Behavior |
|---|---|
| `int set.len()` | Returns the number of distinct elements. |
| `void set.clear()` | Removes every element from this set. |
| `Self set.clone()` | Returns a separate set containing the same values. |
| `Self set.intersection(Self other)` | Returns a new set containing only values present in both sets. |
| `Self set.union(Self other)` | Returns a new set containing every distinct value in either set. |
| `Self set.difference(Self other)` | Returns a new set of values in this set that are absent from the other. |
| `bool set.contains(T value)` | Tests whether the set includes the value. |
| `bool set.add(T value)` | Inserts a value and returns false if it was already present. |
| `bool set.remove(T value)` | Removes a value and returns true if it was present. |
| `list<T> set.values()` | Returns the elements as a new list. |

## TimeSpan

| Declaration | Behavior |
|---|---|
| `int TimeSpan.total_milliseconds()` | Returns the entire signed duration in milliseconds. |
| `float TimeSpan.total_seconds()` | Returns the entire signed duration in seconds, including fractions. |
| `map<string, int> TimeSpan.parts()` | Returns a map with sign, days, hours, minutes, seconds and milliseconds. |
| `string TimeSpan.format()` | Formats the duration as days.hh:mm:ss.mmm with a leading minus sign for negative values. |
| `TimeSpan TimeSpan.add(TimeSpan other)` | Returns the sum of the two durations. |
| `TimeSpan TimeSpan.subtract(TimeSpan other)` | Returns this duration minus the other duration. |
| `int TimeSpan.compare(TimeSpan other)` | Returns -1 for shorter, 0 for equal and 1 for longer than the other duration. |

## Stopwatch

| Declaration | Behavior |
|---|---|
| `TimeSpan Stopwatch.elapsed()` | Returns the accumulated running time as a duration with millisecond precision. |
| `int Stopwatch.elapsed_ms()` | Returns the accumulated running time in whole milliseconds. |
| `int Stopwatch.elapsed_us()` | Returns the accumulated running time in whole microseconds. |
| `float Stopwatch.elapsed_seconds()` | Returns the accumulated running time in seconds, including fractions. |
| `void Stopwatch.start()` | Starts or resumes timing without clearing elapsed time. |
| `void Stopwatch.stop()` | Pauses timing and keeps the elapsed time. |
| `void Stopwatch.reset()` | Stops timing and clears the elapsed time. |
| `void Stopwatch.restart()` | Clears the elapsed time and starts timing immediately. |
| `bool Stopwatch.is_running()` | Returns true while the stopwatch is accumulating time. |

## AsyncRequest

| Declaration | Behavior |
|---|---|
| `void AsyncRequest.get(int timeoutMs, string url, fn(bool, string) -> void callback)` | Queues an HTTP GET. The timeout includes queue time in milliseconds (-1 unlimited, 0 expires immediately). An expired request is skipped and the callback receives false and an error. |
| `void AsyncRequest.post(int timeoutMs, string url, string body, fn(bool, string) -> void callback)` | Queues an HTTP POST. The timeout includes queue time in milliseconds (-1 unlimited, 0 expires immediately). An expired request is skipped and the callback receives false and an error. |
| `void AsyncRequest.add_header(string name, string value)` | Adds a request header before sending. An invalid HTTP name or value raises a runtime error. |
| `bool AsyncRequest.wait()` | Suspends this instance until the request completes or its original deadline passes. Resume from the host. Returns true for a transport result, false for no submission or a timeout. Does not cancel an active transfer. |
| `int AsyncRequest.status_code()` | Returns the HTTP status code once the transfer finishes, or 0 before completion or when no code is available. Does not wait or run callbacks. A completed transfer can return 404 or 500. |
| `void AsyncRequest.close()` | Reserved for closing a request. Currently has no effect and does not cancel a pending request. |

## math

`import math;`

| Declaration | Behavior |
|---|---|
| `float math.abs(float x)` | Returns the absolute value. |
| `float math.acos(float x)` | Returns the inverse cosine in radians for an input from -1 to 1. |
| `float math.asin(float x)` | Returns the inverse sine in radians for an input from -1 to 1. |
| `float math.atan(float x)` | Returns the inverse tangent in radians. |
| `float math.ceil(float x)` | Rounds up to the nearest integer value, returned as a float. |
| `float math.floor(float x)` | Rounds down to the nearest integer value, returned as a float. |
| `float math.round(float x)` | Rounds to the nearest integer value. Halfway cases round away from zero. |
| `float math.sin(float radian)` | Returns the sine of an angle in radians. |
| `float math.cos(float radian)` | Returns the cosine of an angle in radians. |
| `float math.tan(float radian)` | Returns the tangent of an angle in radians. |
| `float math.log(float x)` | Returns the natural logarithm of a positive number. |
| `float math.log10(float x)` | Returns the base-10 logarithm of a positive number. |
| `float math.exp(float x)` | Returns e raised to the given power. |
| `float math.pow(float base, float exponent)` | Raises the base to the specified exponent. |
| `float math.deg(float radian)` | Converts radians to degrees. |
| `float math.rad(float degree)` | Converts degrees to radians. |
| `float math.sqrt(float x)` | Returns the nonnegative square root of a nonnegative value. |
| `float math.atan2(float y, float x)` | Returns the signed angle in radians from the positive X axis to (x, y). Pass y first, then x. |
| `float math.hypot(float x, float y)` | Returns the length of the 2D vector (x, y). |
| `float math.fmod(float dividend, float divisor)` | Returns the floating-point remainder after truncating the quotient toward zero. The remainder has the sign of the dividend. A zero divisor returns NaN. |
| `float math.trunc(float x)` | Discards the fractional part by rounding toward zero. |
| `float math.fract(float x)` | Returns x minus floor(x), in the range [0, 1) for finite values. |
| `float math.sinh(float x)` | Returns the hyperbolic sine. |
| `float math.cosh(float x)` | Returns the hyperbolic cosine. |
| `float math.tanh(float x)` | Returns the hyperbolic tangent. |
| `bool math.IsNaN(float value)` | Tests whether the value is NaN. |
| `bool math.IsFinite(float value)` | Tests whether the value is finite, excluding NaN and both infinities. |
| `bool math.IsInfinity(float value)` | Tests for positive or negative infinity. |
| `float math.Sign(float x)` | Returns -1 for negative values, 1 for positive values and 0 for zero or NaN. |
| `float math.Min(float a, float b)` | Returns the smaller value. |
| `float math.Max(float a, float b)` | Returns the larger value. |
| `float math.Clamp01(float x)` | Limits the value to the inclusive range from 0 to 1. |
| `float math.Clamp(float x, float min, float max)` | Limits the value to the inclusive range from min to max. |
| `float math.SmoothStep01(float t)` | Eases from 0 to 1 with zero slope at both ends. Values outside [0, 1] are clamped. |
| `float math.Lerp(float from, float to, float t)` | Interpolates linearly from the first value at t = 0 to the second at t = 1. Values outside [0, 1] extrapolate. |
| `Vector3 math.Lerp3(Vector3 from, Vector3 to, float t)` | Interpolates three vector components linearly. Values of t outside [0, 1] extrapolate. |
| `float math.Repeat(float x, float length)` | Wraps x into [0, length). Returns 0 for a nonpositive length. |
| `float math.PingPong(float x, float length)` | Repeats a linear rise from 0 to length and back. Use a positive length for the half-period. |
| `float math.WrapAngle(float radian)` | Wraps a radian angle into (-pi, pi]. |
| `float math.DeltaAngle(float from, float to)` | Returns the shortest signed turn from the first angle to the second, in radians. |
| `float math.LerpAngle(float from, float to, float t)` | Interpolates along the shortest arc in radians and wraps the result. The usual t range is 0 to 1. Values beyond it extrapolate. |
| `float math.MoveToward(float current, float target, float maxDelta)` | Moves toward the target by at most maxDelta without overshooting. Use a nonnegative step. |
| `float math.MoveTowardAngle(float current, float target, float maxDelta)` | Turns along the shortest arc and wraps the result. Angles and maximum step are in radians. |
| `float math.InverseLerp(float from, float to, float value)` | Returns the unclamped fraction of the interval at the given value. Equal endpoints return 0. |
| `float math.Remap(float value, float inMin, float inMax, float outMin, float outMax)` | Converts a value between linear ranges, extrapolating outside the input range. Equal input endpoints return outMin. |
| `float math.SmoothStep(float edge0, float edge1, float x)` | Returns a smooth transition from 0 at the first edge to 1 at the second, clamped outside the interval. |
| `float math.Distance2(float x0, float y0, float x1, float y1)` | Returns the Euclidean distance between two 2D points. |
| `float math.Dot3(Vector3 a, Vector3 b)` | Returns the dot product. For unit vectors this is the cosine of the angle between them. |
| `float math.Length3(Vector3 vector)` | Returns the Euclidean length of a 3D vector. |
| `float math.Distance3(Vector3 a, Vector3 b)` | Returns the Euclidean distance between two 3D points. |
| `float math.DistanceSquared3(Vector3 a, Vector3 b)` | Returns the squared distance. Compare it with a squared radius to avoid a square root. |
| `Vector3 math.Normalize3(Vector3 vector, Vector3 fallback)` | Returns a unit vector. If the squared length is below 1e-8, returns fallback unchanged. |
| `Vector3 math.Cross3(Vector3 a, Vector3 b)` | Returns a vector perpendicular to both inputs. Swapping the inputs reverses its direction. |
| `Vector3 math.RotateVectorByQuat(Quaternion rotation, Vector3 vector)` | Rotates the vector by the supplied quaternion. |
| `Quaternion math.quat_from_basis(Vector3 right, Vector3 up, Vector3 forward)` | Builds a rotation from the right, up and forward axes of an orthonormal basis. |
| `Quaternion math.quat_slerp(Quaternion from, Quaternion to, float t)` | Interpolates rotations along the shortest arc, clamping t to [0, 1]. |
| `void math.srand(int seed)` | Seeds the pseudo-random sequence. Reusing the seed reproduces the sequence. |
| `int math.rand()` | Returns a pseudo-random integer from 0 through 32767. |
| `string math.tostr(float value)` | Formats a finite float with up to 17 significant digits for a round trip back to the same value. |
| `string math.fixed(float value, int decimals)` | Formats the value with a fixed number of fractional digits. Valid decimal counts are 0 through 9. |
| `float math.Rand01()` | Returns a pseudo-random fraction from 0 to 1, including both endpoints. |
| `float math.RandRange(float min, float max)` | Returns a pseudo-random value between the supplied endpoints. Both endpoints are possible. |
| `int math.Hash32(int value)` | Mixes the low 32 bits into a deterministic signed 32-bit integer. |
| `int math.ColorRGB(float r, float g, float b)` | Packs normalized RGB channels into an opaque signed 32-bit color. Channels are clamped to [0, 1]. The low byte is red (0xFFBBGGRR). |
| `int math.ColorARGB(float a, float r, float g, float b)` | Packs normalized channels into a signed 32-bit color. Pass alpha first. Channels are clamped to [0, 1] and stored as 0xAABBGGRR, with red in the low byte. |

## system

`import system;`

| Declaration | Behavior |
|---|---|
| `float system.clock()` | Returns monotonic elapsed seconds since the first call, shared across instances. Subtract two readings to measure an interval, including waits. |
| `int system.time()` | Returns whole seconds since the Unix epoch. |
| `int system.time_ms()` | Returns milliseconds since the Unix epoch. |
| `int system.intOr(string text, int fallback)` | Parses an integer or returns the fallback if conversion fails. |
| `float system.floatOr(string text, float fallback)` | Parses a floating-point number or returns the fallback if conversion fails. |
| `string system.date(string format, int unixSeconds)` | Formats Unix seconds in the device's local time zone using a strftime pattern. |
| `string system.utc_date(string format, int unixSeconds)` | Formats Unix seconds in UTC using a strftime pattern. |
| `int system.utc_time_ms(int year, int month, int day, int hour = 0, int minute = 0, int second = 0, int millisecond = 0)` | Converts a UTC calendar date and time to Unix milliseconds. Months start at 1. Omitted time components default to zero. |
| `map<string, int> system.utc_parts(int unixMilliseconds)` | Splits Unix milliseconds into UTC calendar fields. Sunday is weekday 0. Month and day_of_year start at 1. |
| `string system.utc_format_ms(int unixMilliseconds)` | Formats Unix milliseconds as UTC text, e.g. 2026-01-01T00:00:00.000Z. |
| `int system.utc_parse_ms(string text)` | Parses a UTC timestamp ending in Z and returns Unix milliseconds. Use YYYY-MM-DDThh:mm:ss with an optional 1 to 3 fractional digits. |
| `TimeSpan system.time_span(int days, int hours = 0, int minutes = 0, int seconds = 0, int milliseconds = 0)` | Builds a duration by adding the supplied time components. Omitted components are zero. |
| `TimeSpan system.time_span_ms(int milliseconds)` | Creates a duration from a signed count of milliseconds. |
| `TimeSpan system.time_span_seconds(float seconds)` | Creates a duration from fractional seconds with millisecond precision. |
| `Stopwatch system.stopwatch()` | Creates a stopwatch that starts running immediately. |
| `void system.async_poll()` | Runs this instance's ready HTTP callbacks in completion order without waiting for network I/O. Call each frame to handle responses while the script keeps running. |
| `AsyncRequest system.async_create()` | Creates a request for the host's HTTP transport. Add headers before calling get or post. |
| `AsyncRequest system.aysnc_create()` | Legacy spelling of async_create. Creates an HTTP request for the host transport. |
| `set<T> system.set(list<T> values)` | Creates a set from the list, removing duplicate values. |
| `string system.jsonEncode(T value, bool sortKeys = false)` | Encodes a typed value as JSON. Set sortKeys to true to sort object keys. Encoding errors stop execution. |
| `string system.jsonEncodeOrNull(T value, bool sortKeys = false)` | Encodes a typed value as JSON, optionally sorting object keys. Returns null on failure. Read jsonError for the reason. |
| `T system.jsonDecode<T>(string text)` | Decodes JSON as the requested type. Missing or unknown struct fields and type mismatches raise errors. |
| `T system.jsonDecodeOr<T>(string text, T fallback)` | Decodes JSON strictly. On failure, returns fallback and records the reason in jsonError. |
| `T system.jsonDecodeLenient<T>(string text)` | Decodes JSON using defaults for missing struct fields and ignoring extra fields. Invalid syntax and incompatible values still raise errors. |
| `T system.jsonDecodeLenientOr<T>(string text, T fallback)` | Decodes JSON with field defaults and ignores extra fields. On failure, returns fallback and sets jsonError. |
| `string system.jsonError()` | Returns the latest JSON error message, or an empty string after a successful operation. |

## coroutine

`import coroutine;`

| Declaration | Behavior |
|---|---|
| `coroutine<F> coroutine.create(F entry)` | Creates a suspended coroutine. Pass the entry arguments when resuming it for the first time. |
| `void coroutine.resume(coroutine<F> task, ...)` | Runs a suspended coroutine until it yields or finishes. Only the first resume takes entry arguments. Up to 64 coroutine resumes can be nested. |
| `string coroutine.status(coroutine<F> task)` | Returns suspended, running, normal or dead. A normal task is waiting for a coroutine it resumed. |
| `void coroutine.close(coroutine<F> task)` | Ends the coroutine. A running or waiting task will not continue past close or resume. |

## jobs

`import jobs;`

| Declaration | Behavior |
|---|---|
| `JobPool jobs.open(string module, int maxWorkers = 0)` | Creates a pool from a worker module name. A limit of 0 uses the executor's concurrency. |

## JobPool

`import jobs;`

| Declaration | Behavior |
|---|---|
| `int JobPool.workers()` | Returns the pool's maximum number of concurrent workers. |
| `void JobPool.broadcast(string functionName, array<float> arguments)` | Sets a worker initializer for future jobs. Reusing the function name replaces the previous initializer. |
| `list<JobResult> JobPool.run(string functionName, list<array<float>> inputs, float timeoutSeconds = -1.0)` | Returns results in input order. The earlier of the batch timeout (seconds) and host deadline applies. Use -1 for no batch timeout or 0 to time out without scheduling jobs. |
| `int JobPool.post(string functionName, array<float> arguments)` | Copies the input and queues a job with 64-bit integer output. Returns a positive job ID. |
| `int JobPool.post32(string functionName, array<float> arguments)` | Copies the input and queues a job with 32-bit integer output. Returns a positive job ID. |
| `int JobPool.take(array<float> floatResults, array<int> intResults, array<int> info)` | Polls for a completed 64-bit job. Returns 0 if none is ready, a negative ID if buffers need resizing, or a positive ID when consumed. info[0..2] holds success (1 or 0), float count and integer count. |
| `int JobPool.take32(array<float> floatResults, array32<int> intResults, array<int> info)` | Polls for a completed 32-bit job. Returns 0 if none is ready, a negative ID if buffers need resizing, or a positive ID when consumed. info[0..2] holds success (1 or 0), float count and integer count. |
| `string JobPool.error()` | Returns the error of the last consumed job. Consuming a successful result clears it. |
| `int JobPool.pending()` | Counts queued jobs, running jobs and finished results awaiting collection. |
| `void JobPool.clear()` | Discards queued jobs and results, including later results from running jobs. Worker state is preserved. |
| `void JobPool.close()` | Stops workers, discards outstanding work and waits for cleanup. Closing again is safe. |
