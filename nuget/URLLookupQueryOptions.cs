using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.URLLookup
{
    /// <summary>
    /// Query options for the URL Lookup API
    /// </summary>
    public class URLLookupQueryOptions
    {
        /// <summary>
        /// The URL to lookup the location of. Without a scheme, https:// is assumed
        /// </summary>
        [JsonProperty("url")]
        public string Url { get; set; }
    }
}
