Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114324;
	b=MUHr7OQJrnmc125upTckt7tN56yIlbYdx5fUiHNiVG3e7MJkJ8lrd05TaVkZOGOwmG8n
	 bflLo8F+aSACh7Dxl2bfiERD8QIKfyXR13gR/Axq7MrFTWi6sQ5vtKedcFGg1lXeD4571
	 voCnx+wN9KjDAWbA4AkyFFbvZlcpehcYv/QW0pT3ntiteDHzSTK1YTJtN1bBwzySeHzO8
	 BK//T3l9BMNdO/+pDvH67Nnp/wu9cYfKxUaPSNECWNEbPv6VSyE5Pn/nuIu31CS6WSBGJ
	 AXDgZQKcJPEtNsCe+jY64/A8yyfbJLBFHSAhvoA8/YYxenqFJoiAjWnfueATjBlBIfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
	b=2JliGbhxqtvYGKtnAmagiaMXAzgaEVl7G7myHt4MrEmMQFb1god14Pm6fmxPM7Zs15XL
	 ZQWXuePE8iRAjHMg1MZ3qOxSVzcAt9KseqJ7CA5ppim+5akz8+GS5Ob7Gfsx08xVLkoAy
	 H9tOv58ilmzcshL34VdkeHa/giukgVeI0YAOoyeeVFU8yJiSmDHwPZJDNIwnvDVdopC2Q
	 gzE54T1+FuaWc4/hox7/lTgTuGu3Ssf8RZwbE/IFUL9wWTvPHaCv/N5T9IfydBoWLgUL8
	 Ui957FqUQ2uix9oKAzWqlLIe5dt/ft7Ee1j+rrO/m4jtCiaGpk4RZjI+xGiejRygcJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGRGC3Ok;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRfwrpJr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3FB8606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 08:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3FB8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGRGC3Ok;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRfwrpJr
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18Aure305608
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 08:38:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=; b=hGRGC3OkI6jaG5KT
	/jWIXuowvY5OkB4ifLmhODhLOw2S5c7Vpaos/bf+O496+qoMCjfuLclLxy80ajgg
	FshD4nF3WvVP4xXN4IRV2ymQIpSq0sw9nm7nGCXmtjWW4U+qKJzYDGa509hw7/sQ
	4M057Z5QoXf33UujhIr3JySU3SZifDgacWA1fN7SfxSg0UjhoxSRbew4wrJNHRQV
	bk3avdNOH7MH9LGqHzizYHGwuwD7Nk3pDeST8Q29apnkXGBroYR7SKdA0qGmR9HI
	41pRRgZ9f/2CLKZxMF/9nLzsQCRnyXgRaMUfK1y4DPrXv07bDjYn9PGxd2roSQ6u
	YOP/Pg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbjad8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:38:42 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92142fbcd81so2302956d6.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 00:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796114322; x=1796719122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
        b=CRfwrpJrQrbPaymtBwUSYcGKAtYifkwwavq4P/61jApUP4tIxuNj0DOqiybsUrC0nB
         KxYwDsyBa1aRouyMBEGbsnAqBV+x0ClRombR/UJvBTKnkd98ONJPaEcac52fbkdewnAn
         AnlL9nW/kq/LODu48kKDgd682Q8xaAMEWFziauQhBqIYjfABYVVaVdHiOG1h6POcfHVm
         uQTNbWwqY7GDSUppTcf33fM/XVwk0ufwwsP+QQ2rCO9PDF17m368qYYzGIM7/unkQFlY
         fvk6MVfeEY5bbGgtVJJ+P9IjEyCHhny1mKw80I0wVTitClA2UTxyQm3h9OPX9xzCWvAG
         yUCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114322; x=1796719122;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47hMYsNdadB2YI4XITQAuo8WZw1zBKmlryyD/fcWuHM=;
        b=oaJ6t9fIgT3Tam0Zn03XDkLz+EaTXBl1WulaTMYk1UeXl3NFyTNedswnGsJdnvq8pb
         RXG74JY0L41I7x6p+NhNArvXevnwmXTy3KMq5bfH3YYkmXbfrpZMcumiIZ6Bn4UbJcZv
         PahxzNLDzHoOJVV9GUziSUlp3tFOYj2LRAhHovRblrbc17LZCqvXBpXlVsbGmBzb2CSv
         lLAUDP5iptZWUIbX4VsQhcPH1YLzd26nMqXgdiWMe4zejQxhqRAVshaw0IdWv0mJX/UQ
         TrworzHN1jrubQbgxB0Ff15GLQP3x3k/X1hdOuGQ0zF4HwItoOsF5vKbPyVfO+RLmXfu
         AlUg==
X-Forwarded-Encrypted: i=1; AL+hErEtc0ch/mhRNL17f7kpGeHD4uWvZS8pSXP5tc3/8TxGThB/DXujpE8t2Nw8OIack0peDQBQcz6lzfY2ji8M@vger.kernel.org
X-Gm-Message-State: APuU4Z9bGs9Bq7rHxZqH8TPxPthrck97LWg1rewmG+XdsNesgdoRaSYz
	MR0ez4DmMBoxtdjAIoZuZ/UGO7v1LDG3poU0jp1T8G5ipR7dVKW+VTtd4F0Q02obUOu/m0TXXHT
	982pi+2hg5WZ5NpUybZfNix6QeWfQUDXrkfDtZo3ivmLPV6dRVXp4bYDOPfTSxs+5omrK
X-Gm-Gg: AZFdTZfzDVf00binvdMhMPayAX4QjjknzN0Rap3H06T2ix9G5ToWIwJNAB1thKDsVZJ
	PF/oUPOX0N+hI0ZmRALuB8e/2jtZ9FQKd8oo3IJz3qE2lL9sPowwmEZbnJA/97yxZ6pl1Ruw41N
	Wd5WatktTZp/NTHdbkiJYH8XV0hODLteZl3mL2atC/glEtNz9oaMC6LSPUzITXFBZKaFZA+WLgM
	H/AD9J5Gqy6uIkNcla2yHtVbGEQHBh1zanKxGRmTGvq9NP/aBIEFs6STI4/EQ6++W9mJ0zPS2eH
	z8eXDFYIAQtPrv9hgO/yxaTq2UR+07+bojp4r9j1JyZ1IrcikMGvNe0v/uBW+8tKs0dsdoOBgsS
	o82xnSvagK/ZZxML4Az5Me+5XzL6NBuzdLHvWVBJ2c5ZPbSFsb213xQ9gOmnzwScAu8Z8pg==
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr820896116d6.2.1796114321965;
        Tue, 01 Dec 2026 00:38:41 -0800 (PST)
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr820895746d6.2.1796114321445;
        Tue, 01 Dec 2026 00:38:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1231078366b.35.2026.12.01.00.38.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:38:38 -0800 (PST)
Message-ID: <02068948-17b4-4e1d-9ed5-fb29ac311604@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:38:37 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Fix GL3590 USB hub
 port numbers
To: Chen-Yu Tsai <wenst@chromium.org>, Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
        stable@vger.kernel.org
References: <20261130113021.611298-1-wenst@chromium.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130113021.611298-1-wenst@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0e8792 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=DcLTWjWQx9K5Cgq2sV4A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX5jKHS8UwPrCP
 vgi/s2hSGihIuxI/aeE6gtxkASIrksI4dEzFrZ6CXyh33ChLbmNukvfMVvQRRadrjR1K3P/cLiE
 /EwF0SRh2VpqwwrZooogWb0Z1/38JzI=
X-Proofpoint-GUID: fte2msBIPASYbMXioL_9PftRHTWI8-VS
X-Proofpoint-ORIG-GUID: fte2msBIPASYbMXioL_9PftRHTWI8-VS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNCBTYWx0ZWRfX9xD24xNUsNpr
 J6YeLiGDS7nVeNZgRf8ke3f7VZNlTJFshwYf2L5FVZZbMCuVPjSy60uuwZrpROmcZeSlf5QNHH4
 bhkQkgKukRkMRmaZmewvg+tCbVcfRiMrrZH3oAFauOz+iDCYSwOaLDZU+zf2eR8IYCfsCp4BnHv
 5cpI65ARHND9inMqS8PoQRyNxodeM/O3AVx7JYN828KqQLBZzilAD0ZXN2w3mxmg/VYsFH5b+WF
 egfEbj65TVyv+suDn4YwigU4Fs/BLS2YYqns2UONxYY9bl96r8OUbmKpfjFAqGPDRoxQy9UA6r8
 SzN8arjfIqKASFMJZdiO+o9fL9Y/DVtmZyU9yoWj1w/uXpeZxGkaQ5KNCvO6yr6MxlEttYhpvAy
 gxD3xq5CgnLWIjx7O4IcYLDWEhEOEvtXIbj2D1rCDaQsXg2c+3DFXo657wDlQpMC17Rvl269HiT
 eMMe2PgPmc0DjeKBhZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010034

On 11/30/26 12:30 PM, Chen-Yu Tsai wrote:
> Per the USB device DT binding (usb-device.yaml), the reg property of a
> child node under a USB host controller specifies the host-controller
> port number to which the device is attached. On an xHCI controller,
> ports are numbered 1..MaxPorts across both USB 3.0 and USB 2.0
> protocols.

Thanks!

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
