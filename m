Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638155;
	b=ucEgxEKRRQlxA8eQ1u6VuIgW5N+ir05lgjbHf7Xczr6JoLmUH5XSjXC9VgnX1cWZKsOE
	 8pV9l2aAoUoGheeN5ZnhH5RErv1/r872CwBhb+QCPnoQPDvXUQo34CZ8o7Pb3cylNlkxx
	 NMVoJpTd0qcYG1xJNh5Lc4qEQ/H9xKAzhYYJhXweItJgrw2hUOw58cma9xElL27EyKoRX
	 nNWSw0D0RvhG6P3iso3rjULBLvMSoVsiXjdrFN6pQr1dLtnDABwvg1HDsejSR39fYYvC9
	 dvxXe/lEtXG2EcAr/B+ygo/CWBbIF6MJfMb0mOm2o6AZcwT6E68fW+YwQMhisBDPdpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638155;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=btmpHQyp5X0XzZasdCJgu0ljZWsE25FqhU8Af8oyjIs=;
	b=HP9KUsrYCQ2p8V5YSssg9COqP8CXn5N2xEbCRVBL2zVZXwo7PAVwyGy6yZMYTTWYpT4t
	 zow6+jLQwZGst0d5iO+nK/WjCzMLpnxdxqucPGUzA+XCZkbrnILI8IWInRFZRHSCJp1cy
	 QHC12R0CpT7iCh7YKH9Fe5FtmPq8+veFrSq5GXEaJwIiubRv9M+V5FAPfwzog/OmDGRQp
	 EcEs/ICSJZsDdX2ykqW8+xcGYkUyVck3rhBua3dZ9dEupPrg/0T/kyemlOzVcpudkkiP3
	 I4A+q25327bWcP8RJ36hxwJoFFlZ8Vku+OZOpqMntcKgWEdXdTg0cyfXGYZjn1c3H1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RdT94kDC;
	arc=none smtp.remote-ip=91.218.175.103
Received: from mta0.migadu.com (out-103.mta0.migadu.com [91.218.175.103])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448D2606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 448D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RdT94kDC
X-Envelope-To: linux-arm-msm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3AbVGiVEQjDUGjbMBB1M+ey+78862LKEw9gggcMD0fs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796638152; v=1; x=1797242952;
 b=RdT94kDCQv/MgiX7LZ68tyxhxQgXXEyrFArpzjoUhfI4sthlYi9A9fxe+w797z7gAKB966Ki
 3HjAL/WUPpTibck7WHCe0EyfjJuqqgCYpNTR8d/jdhCMURpNhliHLIb393WKLmsAtLbBa7zvfmx
 MTu4+8VNNNMnOIDcM/2qw0fI=
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b8608e8bd5da7f79;
	Mon, 07 Dec 2026 10:09:12 +0000
X-Mizu-Trace-ID: b8608e8bd5da7f79
X-Migadu-Flow: FLOW_OUT
Message-ID: <7bf65f1d-be4e-49da-b90b-ad9896900642@linux.dev>
Date: Mon, 7 Dec 2026 11:08:58 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Subject: Re: [PATCH 1/2] ASoC: SDCA: add jack ops hooks
To: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
 Charles Keepax <ckeepax@opensource.cirrus.com>,
 Maciej Strozek <mstrozek@opensource.cirrus.com>,
 Bard Liao <yung-chuan.liao@linux.intel.com>, Jaroslav Kysela
 <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
 linux-arm-msm@vger.kernel.org
References: <20261205-b4-sdca-wcd9378-jack-v1-0-60ec9bff39ea@oss.qualcomm.com>
 <20261205-b4-sdca-wcd9378-jack-v1-1-60ec9bff39ea@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261205-b4-sdca-wcd9378-jack-v1-1-60ec9bff39ea@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/5/26 16:59, Gopi Chandra Sekhar Reddy Kanala wrote:
> Extend sdca_class_ops with two optional hooks so codecs can defer
> enabling their jack-detection hardware to a safe point instead of
> driving it from the static init_table:
> 
>  - set_jack: invoked from the class function driver's ASoC .set_jack,
>    just before the jack is registered with sdca_jack_set_jack(). Some
>    devices must not have detection enabled before the machine driver
>    has finished registering the jack, as a detection interrupt raised
>    while the card probe is still deferred cannot be reported. Enabling
>    at this point also means the initial state read by
>    sdca_jack_set_jack() already reflects the hardware, so an accessory
>    present at boot is seen without waiting for a transition.

Could this be used for the case where the device has multiple jacks -
which is supported by some SDCA topologies? The wording above mentions
"the" jack, I wonder if there's really any restriction on the number of
jacks.

>  - post_jack_irq_process: invoked from sdca_jack_process() on every
>    jack interrupt, after the status has been read but before it is
>    applied, for devices whose detection hardware has to be
>    reconfigured after each transition.
> 
> Wire both into class_function_set_jack() and sdca_jack_process()
> respectively. Failures are reported with dev_warn() and are
> non-fatal, since a failed hardware enable should not prevent the jack
> from being registered.
> 
> sdca_jack_process() runs at Function level and has no typed route to
> the device-level sdca_class_drv. drvdata on the SoundWire device
> belongs to the codec driver, which embeds sdca_class_drv in its own
> larger private struct, so reading drvdata back as an sdca_class_drv
> only works while that member happens to sit first. Add a core
> back-pointer to sdca_interrupt_info, and an info back-pointer on each
> sdca_interrupt, so Function-level handlers can reach the owning
> device's ops without touching drvdata at all.

I thought the regmap was already global and accessible by all functions?
same for interrupts.
Do we really need this blurring of layers with back pointers?

> core is optional: it is assigned by the device-level driver after
> allocation, and callers of devm_sdca_irq_allocate() that are not
> sdca_class_drv users simply leave it unset, so sdca_jack_process()
> tolerates a NULL core.
