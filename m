Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490254;
	b=daHuVpCLSrVSY/g4uO0+aR8R8ZDQD7EL0Q1m+h7rc7OwiMnY0yiLzT1MixAvlzNhV2fy
	 TLDVBvp62wRQ7iDBsuXlV6RqMzSO7N9fXEPDjWwyUfdMZslzOoqoIgSfHFfXJlnAHkKsw
	 g7NSRbQflIzdT5kE0hK6NBHiQLNGGKzW/2+3E6WqVjHcC9ac1z9+qrcL/m2H88X+l3ZpT
	 6fY4Ouv5nloGxekvhjXkuO18o5RYP/p6xCS6B8Et8+7WPCDPjgCftHBQvzEHsE5vtkMQr
	 SJFXrPdhvoGINIrXvKCC7J40GW6vjmJZODpNO5pePxEFLFm04nINSiSeFlvGsA4uN7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490254;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8dAJL4oh1yVugMquBVq7wQlfEhaUaCm5qHkQyY4oCQc=;
	b=dNd6axTtOryUq0T2znwrTlh3AjHMyBzrzgmeT6NLV8gzO8faB491+KD1avphImS5wT3i
	 pxuaWjTJ+m+jwImwpyh1RfPdncrcG8YAKcoy6Qqy3fuu4dyseKwwdch9B86wt/JlqIJcs
	 vBSWtgqEOz39g4nDHb7AvlWC/iD9Wpcoc5gfMyRNr1iUifaoCUoi0K+neSy3goauOs2NP
	 4ehF4zCCT6ZNSVAigBAOUKSgD6vXk0CWJsBC/WYBRcGZOFpTKgnlAeoEW3jVsy7RvXQIm
	 kdRmQJ1K0Wjqai+RRZNJR3FUSGPqPyjCwyRodTXDflcc6rPG9JHQRWgP0Sc4cWZbLkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkOFJ7xK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImcayR12;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE0E606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XkOFJ7xK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ImcayR12
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b57c3584183
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:50:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8dAJL4oh1yVugMquBVq7wQlf
	EhaUaCm5qHkQyY4oCQc=; b=XkOFJ7xKomg1zSeNRLYAvIA6op8gIUJ4Fgrqc8TG
	SthcVLMSLdN+dHNr8bKV8WH7T27lVWMZjs6N2KW7J9ZWZNdBdnd+02zcgROuIEgQ
	tfcMtIpUVaVUUYil+lKR04T0mCeQZEi5xtrCP63LqtWp5j1kCPvh4DvM/ZSWYXez
	8jZBxUQdZ3GwN57Uuw/uio/fezfQfRakBf1/V2pbmxmMoZ+4olqvonjc/TJ7puHJ
	fBqEJuoFd5GRK0RhJY08V4o8D983cf/EPTVSeUENuvPXyKgsevX/KQpVbD26sVs0
	Rx13KRZG5mbZBlnb/69yigWuHYOhPoArKK5WsvpFbGvPpw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse74dqj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:50:52 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso549867b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797490252; x=1798095052; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8dAJL4oh1yVugMquBVq7wQlfEhaUaCm5qHkQyY4oCQc=;
        b=ImcayR12PowJQ2VsQGHsbnETmiKgHkKKWrg+jNmHgStHUPkhb6UYGPxHcfbnMqfRsB
         8C4ebU8PvkjpJ1qIwPLSOuFpk4Lxe/tDg+z3Ycxr3j9L+oumUrrMuD7GEjGjO8CTEbx3
         9vLDdjpG9x9Eg05ygjuVkTB6CGdUnz8q2B5N/HaeL5Ldn41Y5hWKCFn/xtildAXqez25
         LN/2CPcrA7u+ONWX4PSoEwBKuXz7gP1SEL8vmNvDXrcZBgpIr7oWsFxbF5x/vokK3Xz4
         0SLAPSdhPZR8p5Gb6GC0t3+uSEsGcB5ande8P4ifZoR/4C7wb7wLaMO7GNqj4gLBAaT5
         SjcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490252; x=1798095052;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dAJL4oh1yVugMquBVq7wQlfEhaUaCm5qHkQyY4oCQc=;
        b=oLCUt4YaIM6YYNKfflY8SHRcJi05NPuA1nJOuzzbUOsk8o9CJpD7Be/Ruzo3rKxisD
         K5MjRwvgEUFcdP28AepDiPWZcmA/AqElTzvP76PxEjABCjx/s4PraquNvWgW3oTDN8QA
         Tz0xQHFGd3PG+KDoTW0jlH1zbhM8wo8GOJj0nwmRiNGP9L1pk7+h4W8K31Xpy0Frv84R
         wmGIrZu317EvMxQ3LegM21M48KHGmAHRVe5tv0Jwvj9JzsYag8+MJyzU2AAAxnaQmz3+
         qmA5/9SJjvUDJBYM4wLhGbH1FZsIewkjMNDf1vZZk75LNMlbYm6uGS9dA0FMpJoUntFH
         XhxQ==
X-Forwarded-Encrypted: i=1; AL+hErEz4WE1XJ4kw4zaC6jdmnbCcy2dQnPFPMCNEltQfWVW3Ci+OGxt9PhalvOv1xwY9Bp6FXW2FvNf2ZgC/CQZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGrD4aqBrdh1RoqpCTZsAYr85PxM5Qs6caqyys1xr7blb5ttr6M
	zmuz3iB4r5KIWUcZkVpRxsGrnRsILBO/UkCu+BGG5fwZ4jh4kLw4cuvnkifM2sXP6M4FC/5QeA+
	yhDGPNzqICGpuqh8Xk2auG/5N9FWTC3QeH9TvPTK5Sw4w+0QuHXES1h7Y1UP27BkQQpbb
X-Gm-Gg: AZFdTZdhzki8HBmESTHW2VshGGx3XVRlSBedIv+i/SCw696RPvgnbP5NQysLZZ8qbuB
	YnK6+yOLb94luPElrhMP+1h6pangxIM+r+C6zS73CVuOti+FnGq2FO9cTdq9as29Md36R+oHHHg
	xBuMSOAAnfDp2nUM/GKnPc7hc/AXyCKr9R95kC1713bGPwk6Uj69c50vVe8q9W7v6js7M+3pPrf
	qTTrHQvP1gosH833bvOdwLy4qGn3IQdMefXdwB5JBxzpGjjo97fPl2KyKQ9Os7O1ZqmPAJPfh8J
	zLW4fsW+TRdEb/NpEnNIFzkVQWp73gLyCUaqJwAzdYk1aULM/FZlZftWbvpvR45Qt6pV60bmY39
	7h2knI4s6bhPnDfOiXxAlBRM/7tK61hrG3lMV6g7TZW400Sw6sKzYjCy4SlWcFdZf5OU+85zW
X-Received: by 2002:a05:6a00:1c98:b0:8e9:301c:89d9 with SMTP id d2e1a72fcca58-8f212c97208mr666591b3a.39.1797490251726;
        Wed, 16 Dec 2026 22:50:51 -0800 (PST)
X-Received: by 2002:a05:6a00:1c98:b0:8e9:301c:89d9 with SMTP id d2e1a72fcca58-8f212c97208mr666561b3a.39.1797490251234;
        Wed, 16 Dec 2026 22:50:51 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm6999263b3a.34.2026.12.16.22.50.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:50:50 -0800 (PST)
Date: Thu, 17 Dec 2026 12:20:43 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Alex Elder <elder@riscstar.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, hkallweit1@gmail.com,
        linux@armlinux.org.uk, Daniel Thompson <daniel@riscstar.com>,
        ansuelsmth@gmail.com, donggeunyoo.kernel@gmail.com,
        lorenzo.bianconi@oss.qualcomm.com, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator
 management
Message-ID: <ayOGQ7+UwDTlsN6g@oss.qualcomm.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
 <20261217001248.2558159-3-elder@riscstar.com>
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
In-Reply-To: <20261217001248.2558159-3-elder@riscstar.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX5iPWmwXr0REs
 ZZL09+/Br3gdkVPL/KkTYBCjHISPXyewbhB7q5PzOOc2SedUEHEZECxegQ3XooI387MR7FPn4yI
 kZV8L/sxMMGpEL05SUM4qfLn+fM5Z5k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNyBTYWx0ZWRfX23cdmyvuRNTo
 MKVyo7L4OaeRbxVBcwRhDO/a4wbhk33IJPpvM44/Zfss+nuilfo8mG5MhLiYKhRW7eVLP8Bylpj
 w16jBJFMid5HL7+A0Opk9V2aCODamvOW6tHA4ObByj0fQayRb8RwZhxDg1uldijV9K0imvtTP1Q
 Y7885P4qa4y9FJZiqE3U1IOtuF+gUuRub8YyfKTaxmbrMXgU0N6BD2bRwg3LzlEi2tFn2Qyk5hJ
 +MeQSCp6erpISHtjpvb80WBo82MF6a2fnk9HRqv42ctR/C+iCbLaYMO8+2O3qjOtmIDBC+Zzauw
 RYvFRoOzAUJ/HXigIEaWTMEydVjjIOKSuoQZcbx8QJcBQ9Pa1jNcM4jaCYqmWQvMevzCkGCgJia
 qt3JXYVrAW0xJzpP7E0cbnL+Mm9YT6MxyC406zPOVWil7l2o49xzzBNAZj0x3jNbQQH/bD7SzFD
 213r2OL15FuuCeknzxg==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b23864c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=ee_2aqc6AAAA:8 a=P-IC7800AAAA:8 a=EUspDBNiAAAA:8 a=eHPiN4gzVGcp_sCE5DwA:9
 a=CjuIK1q_8ugA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=VOpmJXOdbJOWo2YY3GeN:22
 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: 52cFZiNqX-7E8-HSmJfYSqMz4NIJG6Wp
X-Proofpoint-GUID: 52cFZiNqX-7E8-HSmJfYSqMz4NIJG6Wp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170027

On Wed, Dec 16, 2026 at 06:12:47PM -0600, Alex Elder wrote:
> From: Daniel Thompson <daniel@riscstar.com>
> 
> QCA8081 appears in embedded board designs paired with GPIO controlled
> regulators for its power rails. Add logic to allow these regulators to
> be turned on during a probe.
> 
> In order to avoid the complexity of tracking state for suspend with and
> without WoL we take a tremendously simple "always-on" approach to
> regulator management, essentially relying on BMCR_PDOWN to conserve
> power when the phy device exists.
> 
> Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Co-developed-by: Alex Elder <elder@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>
> ---
> v6: - Added Maxime's Reviewed-by tag
> 
>  drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
> index 59084c03e7a95..ec05b77b99542 100644
> --- a/drivers/net/phy/qcom/qca808x.c
> +++ b/drivers/net/phy/qcom/qca808x.c
> @@ -1,6 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  
>  #include <linux/phy.h>
> +#include <linux/regulator/consumer.h>
>  #include <linux/module.h>
>  
>  #include "qcom.h"
> @@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
>  		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
>  }
>  
> +static int qca808x_power_on(struct phy_device *phydev)
> +{
> +	static const char * const regulator_names[] = {
> +		"avdd18", "vdd", "vdd18", "vdd125"
> +	};
> +	struct device *dev = &phydev->mdio.dev;
> +	u32 count = 0;
> +	int ret;
> +
> +	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
> +		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
> +		if (!ret)
> +			count++;
> +		else if (ret != -ENODEV)
> +			return ret;
> +	}
> +
> +	if (count)
> +		fsleep(phydev->mdio.reset_assert_delay);

Nit: should we just do fsleep(23000) here? Since "reset-assert-us" is
not a required property in the binding.

I am fine with both approaches, so:

Reviewed-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

	Ayaan
