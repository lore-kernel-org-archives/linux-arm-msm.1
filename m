Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744701;
	b=dvi9UgSPc2onrE3pZwcbc1oE5y1+8ox6JGkWdlqhAg7tV9gG6K4OcL1o/kCdzurbIUOC
	 XKFBCXSTePx1FXuNFKqZFpvOmtcs73FbfaLT+9dscZQi7PsK7PgWw0u84SfxCb5G+2BzE
	 L5M9IWwuEgadMKI5ukvVhlAhPDbgmM4UvT6wpo97u/VTpF6Bj/NDWrMnBQkStYZBCQln8
	 1d+zj+rQF/QhA/ODmzZC2qytH4V0cwZaQyTvzRfgXUA7V1pOtyq7MmGiQc0BvnG6ExLtH
	 Dd1Z54fdQfCyIawp2xa6KARiEs6DibCo5yXEnnS5gNdpGvTtf/msVQ71GnqR8Chu5jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744701;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=DC/PE0rNhcU20eNHTz0w8q90PcrFqSeIeOi+F9cx650=;
	b=XqDBH9kAgVg0/nAlppM6l03hcOa5SIHb2C0EIe6wE0UlHj/zW4Duy7oL3acoLf/fLM7O
	 Q13yAN4a/XdvAvPdy4zNQi0g7Pb7yKloVCy4v8pK6nXssDrq8ep0lcnW6CP1WcpnecROX
	 9hDwrf5QH+KQAcJ5Crgfl2ZOPY6qWhHUgAHMO6IT1ag/NMPOXfNEeyoUYawleS8JIsyHN
	 Kdgc9WQRT2kBfbo2A4UogrB1W3hiXyLwS2gXAoAz+ublNaE322EpOfL5FDUFZKnfkXzam
	 pk+IHq/CZZq4uI2puGnh/6hcr8PzRD8ppPTl7BnXX5qF1Wrz8YehqkWtBfs1smCErSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=HMqQ+E8V;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A213606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 15:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A213606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=HMqQ+E8V
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id av8TxAqOUV16IaxNExtd3Y; Tue, 08 Dec 2026 15:45:00 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id axNExJwDn2M28axNExl3PK; Tue, 08 Dec 2026 15:45:00 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b1825fc
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=pYUB3rPNxVkG2UVf4jEA:9 a=CjuIK1q_8ugA:10 a=3T6Gmkx0uuYA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=DC/PE0rNhcU20eNHTz0w8q90PcrFqSeIeOi+F9cx650=; b=HMqQ+E8VeeYujhtC9wYbGADVBT
	QQYT5NieMu5rfW5tAWWxMlG9LQNQF8/lYrUpc3WoUHRtQ1/I/zN5ar2Uu5/vLafYutgWHmaX1J+lu
	7uJejCPOnAWQEblt2o67y7PBZVEtKzpDsTr1b4Orgau+W07vcVeRfr4Rbw8DYZmzQuJz/uI2qHlj6
	OeyyxHbhdgYLrq4KcZis8HxWhoCrOVFC7I9czSMTyYSotn8TcnyiNNYVdi1zjIBxjWSVvN+k8kcL4
	C0wPj/tp061kIfMF0XxpT5p6YjqmMf0/bAmbv4WOM8pKxmaBOMgVVV3ozbZ0b9OPRjUYEiP+YUpzD
	K5Q98xHw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:42236 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xaxND-000000004eC-2u86;
	Tue, 08 Dec 2026 21:14:59 +0530
Date: Tue, 8 Dec 2026 07:44:58 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rajendra Nayak <quic_rjendra@quicinc.com>,
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: watchdog: qcom-wdt: document the Seca
 watchdog
Message-ID: <2f57304b-bc4e-41e3-a487-cb98c3d79f84@roeck-us.net>
References: <20261130-seca-watchdog-v1-1-594de8ba2b95@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-seca-watchdog-v1-1-594de8ba2b95@oss.qualcomm.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xaxND-000000004eC-2u86
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:42236
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 59
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfErUhBbrBr/Ii1/jrYLuQ7p8y2mr3j+VKUtb9RSrdPZccFdqT3ag9nzwmA2aDb/85DUHVECJ4jRLH8TihR0JCPNynysnXP/XX2GDyPtJ7CZGG91OP5XZ
 7QipZh8gNoblE7HPsnc8j4t4csRKftzvYa0O2RhtPa1BFmsgmwX5ErFkWNOn5EoyAkxMfevCF/cx4SciFy57h8fGR+V6P0/bxloYJOnoOIDtDVVEiy2s8AsC

On Mon, Nov 30, 2026 at 10:47:35AM +0100, Bartosz Golaszewski wrote:
> Add the compatible for the APSS watchdog on Qualcomm Seca SoC.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Acked-by: Rob Herring (Arm) <robh@kernel.org>

Applied.

Thanks,
Guenter
