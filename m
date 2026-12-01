Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143382;
	b=kBDK3n/d4DvCeJDadZS62FiL/S1pzbReK7g5hixx7h0afMvszUOgCISHLgvsT9B/IJoT
	 nWzFXwq+lNl608fz7q9H+gm6fIggBlaqnjyunPAMHIscj70W9s6ym2yYJBuUa/QSdf6u1
	 sYdnhOue18xpFwlHoLEGdCy+lwxExbkaqDsBYrpP8P9CWAlYBsurYrGhWRMmFA5Od0AJJ
	 ywoQ23nlksFjR2arHFEbCNcPWa/9on+j8MPyftqDmSIj7KNu+b6VEUI6GqNrBO0W+0y3c
	 fDR9o4hu9ljpr6htFPQBD+3hFh35MzE5djTEnX1Lvz0cOxy3ShG2gluQm0l9lUksvZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
	b=LbU7Db83Lwn6DRd2ug15R1tzbrQVqunSc3MMvBhIRaSsoKwt3OtidpavQ5UNiOsrjQ2U
	 ikOjfvz26kDTlsqoKhxHTneJxzC11c9Y/JWt+8DBWih4ht6xU+KcNYW8520wE/BD9M+s3
	 rIxocPHMNUaQ2iTEL4ys78+98X49TIQWVJ988W2qt94RMQcDHx42A2JKwxVahLrdpeyKV
	 UYBqZ2HsYr4DKTdLcfLigaW2Bc1QqgEOSHAL8OIjOjcIiVKL30BX5rH+CUql5NYh0BYDi
	 2itMAfzcK5u8Jz26mlZGQEz6RNyOWUJ8F1xrIx8xm4YUvsy6cWtlKwZROHwDVvqbpVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBBeuzHx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geCUKK2k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EC9606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 16:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5EC9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBBeuzHx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geCUKK2k
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Wt7283850
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 16:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=; b=hBBeuzHxrMh8lA+I
	0M3NXHWXiye7/zkdWl7r7Id9XwD458sRmH0VlWj367v+1on0XRPxHOH8sw3mTiw3
	3wTBo89wFw+EFT2GjmLjDhDRll4/wnpGPUL5vuyV9woIesONoINVR2X2GBbdgx56
	y2rTo+4AN4GVCK8CcADbNxC6e7Gu6WcpfPPznqSbFksLrbrpblIlo2B0OnrQE+u5
	52lS3eO6GtCRV+iL8up3sKcQBi8cTgdA4JWpxjHdAZ/3snUIammKDHZ80jhE4jha
	pmB2fEhdDrSEpBXIlkYoqP2LYQtvCjk+Ca7xH7orQwAzePSsSp8zuAN3b7BuOsmq
	riNZpg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng260b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 16:43:01 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5edfa1bf94cso256951e0c.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796143380; x=1796748180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=geCUKK2k10aLI7lvLF41FplI1YKIeXUPYuIhu4fiv8VzqBNu+1+G703KS0pCETLgM4
         hkqtZaClPPXo+LrQzXDlW8+SmewkZRzSNZu+wG8pjM8P/5+ZU2nIlnNHfd3Ld+lm8YBw
         cvFAAuI5qhNxD2reoUlIjMq36RxXy9qh1kCWfIfUltszZK3RbK5uTxupB2by7x7o+yXj
         vKgv1g0/38647M+yVkcegUnTZusxaFHHvSKd/LZXM1ojTDZ/Hwc5TmE98gok9Ba9s66+
         CyPJHiBuqYlMsFgo2WMWdzzhNb8AogN6Dtp6f+b0G1B7xNB93CDTnaujmRAQf85EbpTI
         FyEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143380; x=1796748180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=pqFuTfrc9ADsJ/mptIxTVgNly2qzhTmZFyq43HOO3JR7ovZurpJQAkYs/H5T4Qq1wY
         P+lnz3i3jNwWS/wnP8PGc/ob/xoy1L2ybpkbkgOZP0EwANCBz8edHIE2CMeRJx4TKiBX
         Ar3Q1o6+DE34YMvdvFjS/3IexMC5Tv/wQ1XzaFgh0ssWeblxWyf1P/8XwNnjE0fhmE7u
         JgFepkmAtj7CZHFU60qynLwxZW5ADDTE3jyGpLsc8fJEkNi2uPcz+aO6jzTjFgYgcPHr
         qd2J0W1RcYQfOjosS4b2GxfQq4Y+vYirZzZDSIHdYBjemCJSNqQR8UQgkfAWtK6lBUW0
         lKaw==
X-Forwarded-Encrypted: i=1; AL+hErGUB/ZKr1wyL7EnjcwSdouxYwifCya05P9YOXDGmb+WMa4cUe4nND1BFAFceY8OBRwVNh/PrCISXzGjrcE/@vger.kernel.org
X-Gm-Message-State: APuU4Z/hGjtn4oTqdbuCkdtFxNZW9nu4W8dDFdsPh7tA7pxiIP0Sdf09
	DpKUMHMH4rpCLQdNKVuSdpN/agts9Xed1ryRVHTGE/WcE9EkbET3EUkryKYIPhFv6Mka3w8V0Zi
	pfum+UxyWpdf3qnCvEBN8+s+9MVnLXh/Dj+fy+DbIEdZnq5dZbcPVXRYYeM/bSpDqQ4ch
X-Gm-Gg: AZFdTZfTkczkdtTouAazSR/gv7he0Wm/1f4KeCNbYILMXiICrItgGSktiFSZNLQ7lMP
	+OlYq2T2zYL04ldb+G7oUlgCAf5uhnkmu1Ih23SqKKWGZNNZkPmN5AXWiB/0wJICPLJSbFp2PpM
	2XZKIUVRt0Q3k0bjl0wb4oZRQLMZl/8Tf0k5UrtbLsHLqIteyOWzPdhSVEladP+aGI49D+JGIfR
	+BG2YbSUrsR5oFiGAtlGCwDCCpgCzhP7xMxBDI1cSZVa52LITKsQfImXbuPfmN5IKJwCymCX1EX
	xsfF76P8uzCcwdIkaXp4dIqgAxQlfRiCJi/KaL0bQkFE0VKCzHklP9oUHcl7oajErC1pANg2l2r
	Ay9Fbr4Tlhw9Wv0gX6bIWUT5wXs/cJ4/DOTTo/EX1m+yMzDmX/ukA0k59Io5j/ASpCACJsg==
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr24495151e0c.0.1796143380066;
        Tue, 01 Dec 2026 08:43:00 -0800 (PST)
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr24495109e0c.0.1796143379558;
        Tue, 01 Dec 2026 08:42:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1257436466b.62.2026.12.01.08.42.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:42:58 -0800 (PST)
Message-ID: <b640aa76-98e7-4040-9605-c63d4268ea14@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:42:55 +0100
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
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 07DkuMYv-ut4mM2-7CW2CyXihrKh7zor
X-Proofpoint-GUID: 07DkuMYv-ut4mM2-7CW2CyXihrKh7zor
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NiBTYWx0ZWRfX+/A0CwsEvdhP
 dUJqJmbDwCbYsQ5KuHlBktfMDVb0Qgp1a4KZw70Q0SZDCaBALY88/9b874J1LSw1UrTsMmJ+n0U
 XOF5XsgBxM7vcDNwz3EnvR4i6thCpawKrqh+mESxD3SDbhCD4ZecuQTmBM4Sq0i2UypL9YpFvI6
 1R+mo6RZJ6JlRtYBJw0WNMt8ThsHYe7tRRY+8/zcr96cLBqFpebUHoux6/KGIefFEVK+mYjsujz
 R8d5nlqKzftAtmtPC62+bZXKbYre+S87oA113IHk5IvbQTV2sqF8T9THNkBkCo6fWerCHY8YYUC
 UjUr/CC55m7jqaAQHtA6aET6VFSss1mInonvioIQ7NMkohGFJutmvpaMcjXpgEDbNjMjxS5fTP3
 6Vufs1S7guCnb0vO977Sb2/F4djScsqTSWvcTCd33eT5Ud1Sl7S4Gp2agZcTVy8kkcJuYi5UH6m
 hNaHVEJ9waeJt5c6/TA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NiBTYWx0ZWRfX4/RlpF2jC5Im
 LIsDcv+3VnHaC+/5/m3KWCncEWeW/pyAwMnDnpzo8h2qUUsF095Z7Y0Wbotb0x94HIOOrKpv8Fj
 4lVF1M9b4Jz9na/9BRr/RIicCR6aImo=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ef915 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010066

On 12/1/26 4:31 PM, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
