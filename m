Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622255;
	b=sFj3Ghu0lo18kXd0FsmfO9ADOasfOtA+ThAgW0iyK7h+z+fTBKRoaoNz8tnQk1XM1FbG
	 EkP0Jr5IMNSG0x4Shg1wyPCPLft9FUDPJNdqrel8B1oW3+1q7efY4S+zLlKCvKbzURd8R
	 9Gx0yqvtTn+/NYvY6BoIB2NzqJNyUFyFBbaokvd/sVS2M0JGtCpfKRLLo57Lz+ppmOHNn
	 tUa0FKOSz6/NGzdKd4xjlFwlq/BYFUkZoRdcs46CXwf0yBwnGlUFR8AfGMifx189hdIIN
	 HEaJiwiP5mVsRKNzT0d9DMUL4lgIzcynLRDk7q41bhRs/BwOpsNYxdKFoJakMhS2DTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622255;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=0LDOpS2CwHVq7+lOXg0w3wQW93XczEi+Sv1kvNmXE5Y=;
	b=fOjSzHq7ork+5KzPzuwuCgOyyt9opB3HvybnmKd97NkmLIkrtcUTCyRdFRUmOpVZkymb
	 Ni/RS9io07bXVoI8QYXFr2/T0XfI/08JBV1TMHY6OZHTMT58golypYUB9UewmLCuKuYaj
	 fJ+zC0nByl4ierKnowWGCQWcxrpq/MvGWWhAg3zxqsn8CtbSatVVcehnt7p2w7ISLGw1D
	 yE/o4bMAp+OFojZsUjE5CnhSN+8RQ88JKM9tAX6OTqZF3LfCRMbjPf6aZpwK55VlRZFoQ
	 5qw53XfcWlM63U8lL9PNB0BpfpJyTfhWbLhT5dOML6modmtzRPYgjujqh+z7Xsqkl9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b="MGaDU/+h";
	arc=none smtp.remote-ip=95.215.58.96
Received: from mta1.migadu.com (out-96.mta1.migadu.com [95.215.58.96])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EE0606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 05:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55EE0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=MGaDU/+h
X-Envelope-To: linux-arm-msm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FfZxa+9XNmEQQpZTS2N0yLaN6mEXEE64t3WGFFM3u9c=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796622252; v=1; x=1797227052;
 b=MGaDU/+hrAzwWaFVb/2R67tSBJd68XJXboyPvt/ImwXjp0VQWh15WxrNbE2Og5/2nE4QsZ3K
 vb5/SjXmMvj6x1k2vDYYk4FGWGu9FsZc5psnjBb1kKIjM8bBxoFinqppSEsfiNskQVzkyAzZuy5
 ml9oMBf9yHI5zppSBAqkUQkuRwMW5FNMRIM33H0HG+22wcs75TysRDOxDoCHYY3l1D1j8qKaZ95
 WEz/9FZapz8ygcsPcsYOvTLzqDVkuYPf6g9a9h9WnFUuNs3ZaocaLmypJIuDq8o+zdZHfUKD+5G
 e3CQb1MG9E9/ucQmvsqR0vb+VOq2Hp8+pl+9iZ10NfeQA==
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a2652ec0cbf2acd5;
	Mon, 07 Dec 2026 05:44:12 +0000
X-Mizu-Trace-ID: a2652ec0cbf2acd5
X-Migadu-Flow: FLOW_OUT
Message-ID: <3b52c9ed-422d-44e1-a064-3d0946474fcb@packett.cool>
Date: Mon, 7 Dec 2026 02:44:03 -0300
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
Subject: Re: [PATCH v9 2/3] platform: arm64: dell-xps-ec: new driver
To: Aleksandrs Vinarskis <alex@vinarskis.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: Liviu Nicoara <lnicoara@thinkoid.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 platform-driver-x86@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Tobias Heider <tobias.heider@canonical.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Stephan Gerhold <stephan.gerhold@linaro.org>, linux-hardening@vger.kernel.org
References: <20261207-dell-xps-9345-ec-v9-0-682283292169@vinarskis.com>
 <20261207-dell-xps-9345-ec-v9-2-682283292169@vinarskis.com>
Content-Language: en-US
From: Val Packett <val@packett.cool>
In-Reply-To: <20261207-dell-xps-9345-ec-v9-2-682283292169@vinarskis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/7/26 12:07 AM, Aleksandrs Vinarskis wrote:
> Introduce EC driver for Dell XPS 13 9345 (codename 'tributo') which may
> partially of fully compatible with Snapdragon-based Dell Latitude,
> Inspiron ('thena'). Primary function of this driver is unblock EC's
> thermal management, specifically to provide it with necessary
> information to control device fans, peripherals power.
>
> [..]
> - Given similarities between 'tributo' and 'thena' platforms, including
>    EC i2c address, driver can be potentially extended to support both.
> [..]

It **works as-is** on thena and doesn't seem to require any extension, 
I've told you that already!

It would be nice if you renamed it to something more generic like 
dell-snapdragon-ec.


~val

