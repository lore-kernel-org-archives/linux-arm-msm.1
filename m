Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352391;
	b=Tyfjtj7nWeyWs/mdin52yEeF1n2KA/puDmA4xRKbXYF294czM20kUrLDpEVAFYka8yTr
	 GVrqtXxDY8bfteYukrwAkap1sLoV4K+nuDpzrToy3RuNJWXnusn2PzufiBqHBzLcDM8QP
	 zrr96oMateGNmJoeoy2j9EaoElc88RnMrBjfa7CumMyBMMV5tPsfYL4gVsrkO9dYZynBU
	 wbeBpfJCPNJVJDlWW5rQvcdnIEn+IDjTCIHyJlnbnXOcxA5ANfdv/vU3YFzFnSl/cSH6v
	 +HYYpqU3nWzQA39/wrvmKZc2p/ShYclHLlB1uKXFy/MkXvaNVgpdWm1zy9JUNsbcK+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UnK+MY39RIL+7lHyk0gQlYri0i1CH27O25rlER/feYI=;
	b=FrMlYQY6tK79mwa0Kdi+C7xQieupK48Ohd1a5RCU4Evi4ryLe+wjc2V0tAEEAFedmHKi
	 oMX8VSEddtFHRSm4VuhwfBzoWa6rky7z1CqvDKr9Vd+5XmB20BM4SrcW+d9mafNMcltVx
	 QA/0RqmtFFL9cACUZhURXapVhFePnGNEhQ4cf3AjcUAhR2ztq9zegCo/HK7CB3rft0/xS
	 fjJ7XHXBGGDDMR8nkTLrlEDMMIF+nPs5tA+KnVSlxsRvgNXy2x4UedQA7lEaMahhrFHKk
	 KpqkXb4L9MvVQtHGx5Gh8YdV1eiD3b6IrBjEt/m81wV8M3nV8CzJw/Gx9fSOHU4+RXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="JvoUWF/l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTZHEF3o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF52606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JvoUWF/l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTZHEF3o
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WR0866883
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:33:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UnK+MY39RIL+7lHyk0gQlYri0i1CH27O25rlER/feYI=; b=JvoUWF/levg1Lw8V
	8M3XkIyINg1e+w99QQ86MWuUSSOK476h4lENqzlh2F8slkGUhNzU+xWjUZCuCViT
	xIySKkFLCIO0f+HLIdWSndaM9F4xpgxdHDU7vZ8z7JcrCPIj2HP/Uui7ogpuqR4s
	dsTVCtETYE1voY11c8gdLv1FdvrH+5sacj6W3AUlXs+zjZKANX/MhQ7DD4Zpj/9v
	OGzoKZaeEuKcwnoKkORM1Na3u2lgbTLBRU1fOf7erk5ypCSCD2ZGeuyaC9Keze9e
	Te8L4MYujVFNALHoaZBxIbJOj9/zew0D3Iuqo5IQD0PH50fiX+q7Y+labVT0fdwG
	PpI1Kw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0avdn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:33:09 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99f22dec700so23099241.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797352388; x=1797957188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UnK+MY39RIL+7lHyk0gQlYri0i1CH27O25rlER/feYI=;
        b=GTZHEF3oGPsP5dr25NkKlWwJe3KYc2qdMKnAVTLFfvozpjgwLHHG57D34pz5vl561x
         RNCZ+k2OlLaibNMLoSHaWkS2sZ9cmd7bkbswApWJ7MSS+3Pz+iRX/4YOLbUuH+nmNLqF
         ffj9L4z9zwWLbruVTXX/+mTWAyWTfh4eiqLC3BU5PuWd1/6oJ0lr4ob5udfzCtv97xXU
         q1wWWyZWkTdwTGWbkLEH1qP3WD9N1/0wtMrWl7eQM0KgMnj1FV35SWPSxKc/cngOL50M
         3sXUAUGzqRqIsWs4pJObPCMQFT8qsqy3JgkC+ZTBjTtgyT+XCbWow2jYXUyfCCyuyi6U
         tirw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352388; x=1797957188;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UnK+MY39RIL+7lHyk0gQlYri0i1CH27O25rlER/feYI=;
        b=s8jdjIKxGPSo18Gv7UKGedRfp9AZbhlZK00W90Y/LXJqE8qTkn8eldfYBbyV5FZGEk
         6RyKtHxgzlf5vEfV31NcuB7keZzXE0T/648SnseNBCKbP5NtIEs/h4TAnDGIqdS/521N
         +Y+596+vVXOxV6WM/csutRQfYFJKR/oYsY859632G2S4PkX0x5Zw4YDlatzPlwDXsuIq
         ftCLx8j3dRKnKMOQOeNAHNxGX+sO42QaIJsINnk05z0Hzl1Q1Z2FyVIWpzO8wUcYUDvB
         i50w+cONFlTfDNnTACc+kzfm25zzX7fJ01vcSISmj2gJKGw2hI3PkzFtQrJBqfOiFhQH
         W1zA==
X-Gm-Message-State: AB4q+uEqjHzxuaJjlghovqRKd7VSaIkbpIWDp87UGVIFjT68LwJXRT3p
	0n+/L1T5iKzGf2Tq65zdCFI1EurJgTQFVPxkjaG61V/hFU1yR1UzXkLa96CMDxaV7P9lFNYK9U8
	8q56OJ00WY+oJtPH+Slj/1+wOytz1K1cO6N/Zz8mgjXtTgCyyhqCRQZMb5oq/UIC8M8Nfrx2cH2
	7D
X-Gm-Gg: AZFdTZc68NjPtvYK29gQIYSTCbYynUKMKrE2XvOn1zmxVpgnSznHSW0Pc0xAmKWS5VK
	pVrDXbyyuXi4edelg6j0GBCHXul1DOEdvcNJbVQdABbKHBbGvI8ImSM8KkAxXNy4I/Gqgcv6OCU
	Lp//dbheCAuewiBd+MyWLJtsn6GrWQutHf/YZeO8m3rzPUIOPsdoDHoHxmdXW7uUHr0H0p00Aw3
	TsDRQKFwFfy4Rw9Jo6Z1QNr9Lnpocv3PuufiJiNOhokwMdqFNW7BnPX9kG9dTX0cb5AF6Wg0Kh4
	hpFQMjp4BvodJljD9kGC2hll30LsJp7D1FXvKHrNHZSLGg9gULCZbd+jocR01F9B5sS9hva5Xc0
	gZRW1SqEGiqfAzyFeoVyEiVG94R9fVTaIyAnsizuo53WOsjmCuYHbgc8D6rNkE4yMscmM4YM=
X-Received: by 2002:a05:6122:4a0d:10b0:5f0:1ad4:7fea with SMTP id 71dfb90a1353d-5f1ab3e1a3cmr195184e0c.1.1797352388334;
        Tue, 15 Dec 2026 08:33:08 -0800 (PST)
X-Received: by 2002:a05:6122:4a0d:10b0:5f0:1ad4:7fea with SMTP id 71dfb90a1353d-5f1ab3e1a3cmr195107e0c.1.1797352387714;
        Tue, 15 Dec 2026 08:33:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783fbc0sm77549766b.46.2026.12.15.08.33.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:33:07 -0800 (PST)
Message-ID: <9710a119-e5d1-45f5-b856-de1e29cfd7ae@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:33:05 +0100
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
Subject: Re: [PATCH] watchdog: qcom: do not modify the platform resource in
 probe
To: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
        Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org
References: <20261215-b4-wdt_cpu_offset-v1-1-8708f71dad29@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-b4-wdt_cpu_offset-v1-1-8708f71dad29@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX80EpUKE8OEON
 s1L6lY5j6F9lqmwXsELlpN0pXFl5cC4I4R+2qnY4FQNAuy2xFrYR0z0hOm+PV3/W3lcLMXbI6iU
 Z3QcM9RHe03OabW71LcEvJYkO/iwCyz4k6Zo4daGkrnNCLEWBqZOU2/2n1HKNaJnWtJWwr8+jv6
 o121SD83AvBUYIMEAMFzVQ7mVeh3/GHRhwAG+GiRFgLK5V8Tn34nKQiOwrVtHjDrwYvniuHVU8R
 mlrB/nMvEPpONgW/Q7gZ5+FBDNl0roNcKUd3nBRAt4W4QtZvl+pRmy+w+ZAPLEKM/Z38VPmnKR2
 VM26vCfheniNkrQhQGYPVIiWl9QY2S8pdvtrooADkWyGVh+KV9PSBwb/06JoAMm7jejVXdwbpUi
 9bjEBgeJAXWAjXTP0LsDlN6e4jOQTsbCzaZAnoQ7xFsBupETwyTjGwdIxuQU+MsukYt15jBuvtQ
 z8sM75J6JZ1vPY7m7nQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b216bc5 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pz7N0a1z8-a1ACR5OcQA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfXygjtDkwlna6e
 dFQanLuJZLzUWLNaGUwQMkMiX3Kh2LWpKJt1dXLaaHhMnCCtF2oFMCW39N+8Z6hqO+iGrT73XZQ
 SoWHXN8s/3cazgWSrSptGDkKDlIOLGg=
X-Proofpoint-ORIG-GUID: 0mnbid0yVrUoMziWgVEdfnuJ_vIKBy7E
X-Proofpoint-GUID: 0mnbid0yVrUoMziWgVEdfnuJ_vIKBy7E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150065

On 12/15/26 5:07 PM, Anup Vishwakarma wrote:
> qcom_wdt_probe() adds the "cpu-offset" property to the start and end of
> the platform device's memory resource in place. That resource belongs to
> the platform device and outlives any one probe call, so a second probe
> starts from the already shifted range and adds the offset again: the nth
> probe maps the registers at base + n * cpu-offset, and the driver then
> accesses the wrong address.
> 
> A device is probed again after an unbind and rebind through sysfs, after
> the module is unloaded and loaded again, or if probe fails after the
> resource was changed and the device is bound again. The driver is
> tristate and does not suppress bind attributes. The SoCs whose device
> tree sets cpu-offset and provides the clock the driver needs are
> apq8064, ipq8064 and msm8960.
> 
> Map a local copy of the resource instead, and leave the platform
> resource unchanged. The first probe maps the same range as before.
> 
> Fixes: 0dfd582e026a ("watchdog: qcom: use timer devicetree binding")
> Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
