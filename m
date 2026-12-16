Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421828;
	b=oH6O4ZxoF7cbJ1G6BFOHSLnkvNGESpBTkvY11a0DVxlQqIkcpw430+YaUWpisIycIyLz
	 EGgyfVuGK2JY9b/j7ryVDHV6fzVeTFoYCTFOMOqdH+pJmUcRyFYve2cIRywYLV2O3LXij
	 /6t3fse0yn3cy258kN87lflQtmPRpM1GNFjWWR8FvMEa+HauZFEAkBavi5c14mMbuNg7b
	 RVVZ4smZFd/Eiupy9Lne1WjwKZuzGR4p25jDysTJMqJnEE83hgtBR87U6x+tqemWqW8lI
	 uHT4+O2JbOeXUa/8O2DqufMnkVEiAGKRHWG+hKR7JWFiMdo8MF8Mt2Ioa6b7bLBlInQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=;
	b=h1Pox/7C8f6j4DO+cwhPWv5uUk3han/RNlDL7GP/Ru4xtl5crdDsksc6JMxcYClI1plM
	 tTKzNKbdhtHVXTEPGeNVnYNTO+lIuWlClJl+E8RCU4T79ddQBm89WV/9rCMJyeHDhPhG7
	 3FEO01fjXB0a2isgAQlPuNpbM0a5Rzoth3zqAs4DsqOzk09HAotFGMD4oLdYCWH7qCdv2
	 r0D0BL1/mdRRJ+5vZXrNhkgl6FEgfWOWYYJChu6JKCXnXkZvQXWwF3RB6nRERB0yPcRhw
	 hPI+64L5sz1XG9e/PUaeaMhHcShwcO8p90YjWFL8w8ppIasWCCItSsVesd81lvNNkJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq48VNqh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C12fQjE4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245CC606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245CC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gq48VNqh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C12fQjE4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbDiw088756
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:50:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=; b=Gq48VNqh3USSayiT
	mSdKJkFFS6v9CKQRFZE7wL41AHDvNBkoeZ3MZgwCuoooEF5f4pYOrvyvArHUEgoT
	B+aRM1Ry8K7MyPNvr12g9odwD3/Hg6XLOmVadUU0O4cf3PkAyGNsrzQkrZ9An8Qj
	B6bn9G9aWLTgOc4SOc1BUMNoekM+mWoOPzpIlKhF0JD0HfzrNLxBadlGOgkRe143
	8bEn5YQxjB7f+x73L6Ipj3wI1p2xna4oeXKz/3X8YT+TyOxSOP5a9essyfkCum+y
	r7MhwGeI5K2qLO4nv9gO2cyxdvrlDTeGeTSWSHQbFqw1uo1VRNCE2cQEsu3uc6aL
	vlNyug==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2fwn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:50:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ece5baa1eso2611951cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421826; x=1798026626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=;
        b=C12fQjE4sUxMMe/4kNYC/ksItPeZ8k55smg+xo84r+p1tmUvq1eveKVP2qHHnSOiAF
         o3sDiWVTPyrYOuI3P9fQwQeZXII3WSiajRLggv7cOr6IyYVlAtzO839XE/4LRpf19ojc
         bmsIMWr6z2ciEtzGpOJ84dAfadrKpTSxvA747YNEFQeMuSA2Tx8g/uiAC/5SlzH/Ghaz
         xzLWO7zLt0AYq55y2Dd/EDjwmh3me7RQRH6xyzY4XQd/Ym3hN0+zjXVW4qgshwCu0Jda
         IDDxEie2ViM5mv8s4phODz3G/k5muRD8q+DR6V5NfgKQVmOXof49rmXA0MDhHsYTrdnz
         Rorg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421826; x=1798026626;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GkiqU88zSvfzww/RwppjTPhoIBHUjf/uoSXG+569aW0=;
        b=K7feocnkRxQ2+hQDiiZ3gHeNZDWe6G57YN8qLHS+OkhHPgFTK8At60eT2DVg2q3v0+
         mxq9rCkF17hoEvi0rxyDh55xbp4bv5Wh7EsXPQ597hMUBQ8QFCGhFDmtYBt6Bp1AS4yz
         7EaAnCF0AGcnG75Xqo0X19ja/bm4z+J2tDzEiKU+g70kMMy6g3izG1WpM9pdr7iwAU08
         GK6SSPQutkzNT7XX6qCUpha9oc8Yw+Rh/8mMocAfd8K9h9zQJ1Gg+o0wdTpzIpr0zBCU
         MpwoxfjsSXzkvC4tBJASYu4+5nZ3OVxaY1ZHIF/80nObeBs6WuKrotAUxYYzuVBuy/QH
         D/yA==
X-Forwarded-Encrypted: i=1; AL+hErEhe44KZJKA8KDRmc0kB+LuztLBjKD4CV83bDOkwfVanYdMhvpHhMPR26Ls9s64myIBGwk7qYw6vl9gyvkq@vger.kernel.org
X-Gm-Message-State: AB4q+uGHjE7qYAs+35Je5hqoxeKP7N/e99REqwVjR7hG0ZodSOSnizmV
	IfzB4382W3p013aPjgBPdnfdHYr5WBVyxv9ChZiRJgo8cc5FH9OmItr2aLfciNNDQxHtwMEvOK3
	maHFJXkxwgrApWnEMrdVqjRRc4hBpn6QSnoaMLAgw01z6d0A6LR+TIVkLq9+TS02CJAys
X-Gm-Gg: AZFdTZeR9PFXnOAp2mx/UOyrBv8IiL0p6J9QO7SzLEO92AIZtlnyug99jk66k448jPt
	AEYzzKcWVqe6gfhKntXUA4n/rQiRBBvKGqfZCrHMxALgA5rMsmoEDWyams3U6cuqXlq8TxrMT0T
	8zOBIWKV1ClGkwFPqlld85HJ7p7R5IJLE0v6vyzpAbX8fHXYyHBYJYfweZEKyWvUJJsipQWRCrE
	cGBzBhRa5UEq5Fp7FpOj9JX+aSCK7zOIUZ5vjKVGCSeEwn9WswX8rb9CQAKR3G/Ic4T8Tp2IQa9
	Wx0tgycejjjn//p6iANgW115C1koSIOZY+iNeiq7civbco9bpBWRHVdr9M/87C2gXMB6GGPHYf2
	i0dlKRuoPRgWmautBt5QWDKG8vDA+hovv95LSh25CS9FZwQs451S12yosAC/+jyTNzYNPiReFlv
	05354ChA==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr45441391cf.0.1797421826262;
        Wed, 16 Dec 2026 03:50:26 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr45440841cf.0.1797421825594;
        Wed, 16 Dec 2026 03:50:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb1b4esm71780166b.43.2026.12.16.03.50.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:50:24 -0800 (PST)
Message-ID: <f13ada18-ddbb-4135-8dab-b1653004a7ba@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:50:23 +0100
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
Subject: Re: [PATCH 2/3] platform: arm64: Add a driver for the EC of the ASUS
 Zenbook A14 UX3407QA
To: serdeliuk@yahoo.com, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: platform-driver-x86@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-b4-asus-hamoa-ec-v1-0-54a0ac6944de@yahoo.com>
 <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-b4-asus-hamoa-ec-v1-2-54a0ac6944de@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b227b03 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=PwCngG6mf6fvt25k:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=CjxXgO3LAAAA:8 a=FqPoy-119Wrno91gxCsA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: E6xCj-_juxRa91ACHaKcImVLexsCNwvZ
X-Proofpoint-GUID: E6xCj-_juxRa91ACHaKcImVLexsCNwvZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX6OgFSMiV8028
 d/+lgFfR0/GC4EqHcWeb9N/QTh4tSmhFom6x6elCWDfpZOFlqbO1PRco9A3jItp/Qpinrc7BJX+
 vz1BExdYhR+ooaJ9372OgCbvh7ufCXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfXzZ/gY9qS2Xpm
 KQ/JFykgxyOTwAiFaaRoEqLTwVPK3nDRloLwIWAodq4W1WiQ8DxLju2alUJDpRZvp9WZ92Vqh/3
 nO9SysKuucXzyF0RdIperDxJInA/9X7tHIgAa2n4Citbtxo5NCLTs3Iny4xlldUM43WAqe+HCqD
 K9QHBvf5HxWf4rs2CZPy8T7UzwKa4DvA04og0TnUsZiC1ff6i1pihB+UOKl0kNuYd2mXDvTDhGS
 CGonVhgYBl8TsdlIjzOEieM7fBINK3L1KRsBqm24tJRWVk0YjXVhzEDwq81SQU3e3c33p/HMHKV
 IhRHc4VzVihzOb4iKElFz471iv4otWiyG2U9Zc2d2lDWoTyUnaf2N1/tyEedOW3tM+qn1cRqD66
 49OdAf1Olj1k621fzGIrusJzT2TGzwXtWxxFyqzHBwmSIRNSKPHCBjhrdrvrFld3wlzFtx5zxo8
 /mnpa0qD7Y5ZRWHpTHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/16/26 12:37 PM, Alexandru Marc Serdeliuc via B4 Relay wrote:
> From: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>
> 
> The Zenbook A14 with a Snapdragon X1 (UX3407QA) has an ITE embedded
> controller with ASUS firmware at 0x5b. It is the same custom ASUS
> interface that asus-glymur-ec uses on the Snapdragon X2 models, but the
> Qualcomm derived interface at 0x76 is missing. Its version, event, RAM
> and temperature reads return 0xff or wrong values on this machine, so
> asus-glymur-ec cannot be used.

Did you throw a clanker at the DSDT? The Hamoa ECs generally need
a temperature *input* from the OS as they don't have a side channel
(unless the manufacturer only relies on an external thermistor..)

Konrad
