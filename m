Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798406026;
	b=3g8RA+rzouv8riuyN2qm1Ci3HKIx/7bJ4MzGmklR5VezQo+SiAn5pnTMQwLlTtOstwE3
	 /4vXf45nPa57GXnRvehzUMfBDRLqiSG6FrWeioCDCVtSBO+GRN/OWgJ14aRBTesWuzfVw
	 IngDfS0he4Ha8crlLMDDyUSJSWXYgLA5lItQDY4yv+6MDs0WkkjWy5or/Lm1yCri0JZbp
	 lqoWB+7fnGlNJBC0OgQlXuiQt1RoS7vBEYwsW9MYwlFn0GkToLmmltZCGR+Hsjsv22/3j
	 VrnygOs75HTYgmdfjddUhX3vVOU9FQC3Wuq2rcZD0wUewBDiOgSZmTohb3fBqRT1+Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798406026;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tegkOSZzlruVE782wYVQzUjbH8h4EeksxDamWobODrA=;
	b=HnO7KMTZrdYdYymkqXmEVA6sM+GlMCEuRuMLcbb2jap0pqeh9ay951rv0vG2dOofSimB
	 j1GACSetGELS58at4QedHDk96pxrkYx50iJvFGmDBm5wcscjdmY/ke8HXO0IT9vZDsciX
	 CHHZL/OdKW7AAgS+ejfkOLF3z1t3cDaoUWQzvkXTbZt09iI5dCrVOA/1rdWcWdJR4C+pE
	 4OfTGNrbbNz31SIh2nVzW7gwTfPkMYlpITxrs8PiFf63B9ESqdBMYlF2S2vREPRz2JrBx
	 yXrLHfTZr1FjNoJ6xZxQtAFfNOWM2Q7lfOtwo1PcHUtcrkK+h4hpl/rBI7dWTvppzAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dtc9XlHv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmFHmuZJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8533F606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8533F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dtc9XlHv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmFHmuZJ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK18Dx022047
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:13:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tegkOSZzlruVE782wYVQzUjb
	H8h4EeksxDamWobODrA=; b=Dtc9XlHvJO+PTThWxFbCDUB5HQUimcdsZgxppTkN
	oaMN69+GVv4I7wSsgc4h2UsJivPyNJzcYz0G3lMHeL99QfVZ2OJf+hOxTnFNzbF3
	C+iwRHk8Uxe2sY+UM9/wDD9IPffkErZsqAqbCGb+JRnY0txvq687ghg2MD50wARq
	DmmdcfJxIt+zE31MkyU9qarPsskLWbZBxCModDXA/C0XPOIeGRtGz+qzxcBA1fiB
	0Dd3NWEQiTYe0s0AROgK5X3FMoaye5wKA5gHleUYAYTHFN9B+/Q2yK2K+/qSF/Bk
	mkqAp07KodrTJ92LMc2/f9DqGejjsXQ/igPcbFZmSiDZ4Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9u1mm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 21:13:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95370f75e01so665703885a.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 13:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798406025; x=1799010825; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tegkOSZzlruVE782wYVQzUjbH8h4EeksxDamWobODrA=;
        b=DmFHmuZJlu/lrYqnTF1JUSdX03NKVWvVjxW0ZerSj5WP5bvoDPBIdzzD5mgUC4NfzV
         sPxKzDuwbNQZsDFsPCZtSuIYelcBwbcdpYbSzGkaSbyXQ8A7iYulAtV6VBVkCOZFgvLK
         p0iNfjxQ4/dHtQIV+iUdGqJE4dQ8fa51OJ88nNYOHwRMnA22OhS5NhCY9xK/Bu/Cox97
         sULVL5TFv4fkzIZtMGFoXPUq0u1HDhHLKY2bCZBnNeQ8X0VCHaE8RjucsEwQFczONMrK
         ZOXhMWky1v0V/jRNvpR4z9sg/gqHtPJ6Wby7egvSj0nljrAoQ8zeq3h2ajwV3isSmsP7
         Hg0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798406025; x=1799010825;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tegkOSZzlruVE782wYVQzUjbH8h4EeksxDamWobODrA=;
        b=msBB3hTLHWNtHeE06wATViKNS5nX3l6avkjwHAnRAFRoIWvvOt4Nsi3nWB728Bx7Cm
         baTdNt0AKLUce3Kwe4X44aHwRR1NTz5ElSNoF0pVtKA7H8xgD1Pv/ytjIaFObcEzHfH8
         ELsfbxTIi885aD4+QAT+ZkprYJOTtHhSC/wPNssauxRQgNpU1VoBnSudr03QCpYIoZXT
         EWQH6oDrDEfgHZ7uy5wqNiZ8WIlTSG2kvdHf+ifiteT7REGVcNFKmF/GUF+SZbo5WTHg
         X6WaPbdeSAbYkFiBoaa5Ol6Cre7xeP3IblStsUb+TcLB5MM7u+DUCh3x8F7IZD5NnDe2
         WQTw==
X-Forwarded-Encrypted: i=1; AL+hErFbC5V5sJWzn6mpwaRSroAu59i64lkjELZqWr/Wzen7ht4UY4T73mvXULnnzmoOyspJe0Za7OB6dQ45Bd6X@vger.kernel.org
X-Gm-Message-State: AB4q+uFGwQeyktHMkOTIoq3WLdqXmxwYoKSrYXZwTxxcQTWK+FeMH8QB
	jcqNrGdijy/RHxiw/XwKka3V9MqEDjUt3RoPEpuLb/PaeQGWnjOUvUuXEW2gCXBX5mjYApEnnqJ
	atjlFlNtVoz2KbBPOMPUHLqGl8Uj6fzjLWX/WF68d17JI0SftCvokoy/2IOxoRJH+9XvA
X-Gm-Gg: AZFdTZcmk1Mq/irX5G8E+Vzqsu+0FlYzmW4LjWGfuyFOavQget/6DNBXaGsc0rlBNVs
	lKjaXjURIoO0i06+qiZvb8mTO7w2y7c3P9sE1Z2bIQKM8fyTek6C03wQJjSc14h8jy0papgz4wy
	PVNDANx4GAqvPIJMsJfVzw2IaeRDRy61aC0fzhzXphpyaZh4hOt065YUAbXLstRyvFab1WUNCbJ
	dCeeo58y+tG/tuT2QyvTP5LR9UgIcQWZnf4acJvnEwmrQzM2d8szdTro0IT5Dm6eaT+Px8laH3d
	4t7S0RzxF0W9+g+suSXjXwzfMvlB79FIs5KBEGEb38YlyLmhIeozXcX6ySVLc83NvzcrbcfWsi+
	9wmfyo3QRP5/ABYT/SJFEYsAGlcCT27HkzPmZaPvjTXXSzTsN4Mt/3OqiY3FmQlRAVHa1PKlCe8
	Ma3hZRDCCm+VlOY0tFG6Hb0kgMEKFK9ciEUXeTA+3kkHUplBKQLDgjLOlYM/UUqhdZWWyi/P/M
X-Received: by 2002:a05:620a:2a05:b0:964:8e23:9a9c with SMTP id af79cd13be357-9648e239fc3mr176550085a.39.1798406024646;
        Sun, 27 Dec 2026 13:13:44 -0800 (PST)
X-Received: by 2002:a05:620a:2a05:b0:964:8e23:9a9c with SMTP id af79cd13be357-9648e239fc3mr176546985a.39.1798406024178;
        Sun, 27 Dec 2026 13:13:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5c67080e2sm2740666e87.1.2026.12.27.13.13.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 13:13:42 -0800 (PST)
Date: Sun, 27 Dec 2026 23:13:41 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Georgi Djakov <djakov@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, dragon@radxa.com
Subject: Re: [PATCH] interconnect: qcom: sc8280xp: Keep CN1 and PCI0 alive in
 the wake set
Message-ID: <fiqub2dh4eliqdl65z2rf5rgyfp6hfd3xa7npuoof325r4mje5@n7j6hene644l>
References: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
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
In-Reply-To: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b317f89 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=ksxQWNrZAAAA:8
 a=EUspDBNiAAAA:8 a=uC3DvZ5CLso0GXyetRgA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-ORIG-GUID: DTu8i_1l6hPOc2UOowCZpHma4J_iMraC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4NCBTYWx0ZWRfX4qDsd/ilL4qw
 wzPFog+hBSSZbt0lRZs1MSzxgTcih0jNatzxTVxLNGcukPvoAFTtGF6vQ1VsAMv4raPqw8ulvM7
 2UIS3urQdtkOYUyLLWQlGy5lU8Vjl+nOlOavHQZj41wKZDb/KfL/pxZJJJD1k6KOzzh/tvU5dGv
 HomlxPOx6+zBaftmqnXJy9HwxqbP26jILx/OyEMOy8v8eTGJW0KY5xHiu/9akuk9cfU5iF/SkQe
 XezxjxDHLCh7pw3X/aj6PHz4mHnCCJ7vlCxHKDWKRiO9RD5Qp4NwLXiWUG75AWZpER38lg9GVLf
 /MlAaNp8NEy7vaxKjCPprr+hCmFdi77LwbXpM0LWcSquX7DWpbVlugYa/1LhDZebLHYELiyMIh9
 KwtRr7o7MzmwgWpugGrfvqmlbyVntzJtOTE/Ymx7QKbB7eT2sMv5hUFdEH6/BlzucRjqVYdF/33
 2o6WJHkWSjTe/58efsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4NCBTYWx0ZWRfXy4AE1gRxk2p+
 P+15qTrq45cbFdKWfxia64M8mqzcSwMWYRXLyZJGNyVFvAHF0f6zmlb+SxiIOE4TOoY24l1Ba0i
 D8IDI41WOB6tRmiVHSn3obgQSuj+tMY=
X-Proofpoint-GUID: DTu8i_1l6hPOc2UOowCZpHma4J_iMraC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270084

On Sat, Dec 05, 2026 at 11:39:58PM +0800, Xilin Wu wrote:
> When the SoC leaves its deepest system low power state (CX collapse and
> AOSS sleep), the secure firmware (icbuarb_target_d4_exit()) restores the
> QoS and safety registers of the aggregate NoC, including those of the
> PCIe master ports, e.g. the XM_PCIE3_0 QoS generator at 0x1712000. If
> every PCIe controller is in D3cold, Linux holds no vote on the PCIe NoC
> (PCI0) and its configuration path (CN1), so these writes hit an
> unclocked NoC: a fatal NoC error, the secure watchdog expires and the
> board is reset by PS_HOLD during s2idle.
> 
> Mark both BCMs keepalive. They then get a minimal vote in the active and
> wake sets but none in the sleep set, so the NoCs are clocked again when
> the firmware runs on wakeup, without keeping the SoC out of CX collapse.
> 
> Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect provider")
> Fixes: 2cc0e7454c78 ("PCI: qcom: Add D3cold support")
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---
>  drivers/interconnect/qcom/sc8280xp.c | 2 ++
>  1 file changed, 2 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


Tested-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
