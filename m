Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422840;
	b=nrUTdmayHAftCOYrXBk1yd3GJxJREVxksYfp2mste9+f2NnVzXgjhGii0gOCw/tlLlo/
	 e6XfwZNsJLde7+zbi6++0PVw64KIqmGWVAdsM0zucDQTnVupcCdwB3w+PlpqC7c3XKPzR
	 eDMc25UGwDU7joIpm8awCkLdUfEPk6T2Ro7ENOmZicl/QhwssYB82tYj4Wbs/S5eknbRo
	 yJUr4TD9JFY9eiCfgNRyDI2izoq14WjkasZWEougf+Te9nYeRJZjTwIHD4rLBHD/lU+3X
	 sRww0FtUC+hocEmihERcPwxF729yqyT+DZqiiMYCZtXuef4Ppo/WR/3+L2PaJ2RPK+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KPbEGKztRS6aLo25B/Ls9/67gc/IEAzRD3f+0Sy6XSg=;
	b=GPpRi2puj95b1LPTnmAUPqsd6Zx42viXg/KaqInDe+QZQMT39glB2N3ukYor0ubuhhZ9
	 eev7I4SMZVjstg4KVmEpyhGzIzLqXgQMh57r56rkBD1sAg9kOdPCO8dq++yEv2gp7Zd9g
	 mxMsx4UpjOQaRyxfWg7qtPcji2r57KGdvFyJtjWsl9rsN/P9AEGOsRnaMG9b+SD+GcX1H
	 AxuUkJhII05H1QIPN84W/NsmLYHIActqjIIYFBqNnQTMpSb8nhTaTN9GUtU2QhLLdoNUc
	 QjkDAh/lXXZkyIpz51wH+rfJXTd7QnFdYBnuuJo+MNZIOwZ1rqqYfuMIaXT2CDPvS6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FK7oCupJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d66s4BNu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A400E606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A400E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FK7oCupJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d66s4BNu
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb5De3380507
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:07:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KPbEGKztRS6aLo25B/Ls9/67gc/IEAzRD3f+0Sy6XSg=; b=FK7oCupJC3CMTf32
	32OyHX9QhhoZTwMPVR1vDoRB4hdTPX+yMeplz7dumLg5fzS/sskfTWe3eui65Q2m
	ZQJ0y3HikMalTb8zmtyvw5GsB4StFlfnyNPuwFno0VXg+sValuXBaeZEkmeAUKCC
	piVYF28b7PXR3xjG59ZLKUUNcZEBDF1qIl9uushwQ7e0iqkEg2+6ecAQkKjn7RO/
	4v0HRjm4ak89Rr9dPRK3aEqACHrufW0/YfM105dBuuAM76I67LHdiYI/KiN0Qatp
	FTu5q2pLCNV3q8oaAso84L6aOb8BY8TnIZWVyM3t/sEJCDhrNPbTKID6FH5l+6lD
	4CZvGg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a8ywm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:07:18 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so113325e0c.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422838; x=1798027638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KPbEGKztRS6aLo25B/Ls9/67gc/IEAzRD3f+0Sy6XSg=;
        b=d66s4BNulQZcqR42Pk8QQiuwApGViPKrXEOiRbUFkkY5TauoBN99O7bOIPt2qS1j3w
         Wdr/N3cDxl9wbz+tn/CrpIPOgKdUhKMZqro/mFIj2Mx+LQdYf/If6Xed9RCFAU30dy+y
         UnuJJHDozysqP24Dn12p08FgL78UgkZ+gzAIloO2rvH9L43Cud8ixmeXEBTjDbDxpME/
         1KuarctLokVCPlJRejtMCsl+e/I8PfKFbcJ+1YGYHnYFkYkjdblHTy+jkGDTZqqKB1e8
         maEXQDANUxdHM4guRbCJTs2E7LEjiRFjfi6R0rl2STKUkdp5+fwigLZJ3VL0Zf7pMJX6
         TpGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422838; x=1798027638;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPbEGKztRS6aLo25B/Ls9/67gc/IEAzRD3f+0Sy6XSg=;
        b=VHk0lHg3ujjjAaCE/V8x6QUwbuu+6iih0SrTN9dCx2Ny5oQCBSX2BH/kCG++kNXZPF
         H2t+R48I2xuOY5opvyP28rT2mBkUOzT0WjOAJ1GQksKd2PfHktLre6/blKwiu72M/HFO
         DRxnildmJP6jPTwhyerKEgibEuzZ2hqbel/EnjhOSWa/JSDkWRMfoWiDuyhKkDjrBGnz
         Yd5V5rjw+mx2G+FlJf7sRwtqHEpA1PZM9hc+tlps8Qxggb5WN9ZWET+9XKHoJ8S1t3ls
         g+FUW8TbiU4LU5/uWUhPCK0NXP19gYQlbipSzlfga1tPHOVcam8VAUeh1j5sLJTK2NVk
         QYlw==
X-Forwarded-Encrypted: i=1; AL+hErGyUZ4xiA0pxXCX1R4zXRm65j0ynullIcBvpMbZkkp5D0lDbqmwWQSghX9JnOAytmA0FSlkIT4MOYQjBUEf@vger.kernel.org
X-Gm-Message-State: AB4q+uGGWkNckQrtvzQmOZiy8rEAeG/lh05UnQYNaV9//ev14F4b+Mfb
	VW2T7gsbBz+ZMPQb3DFjno9KFrqJvBMNMIcbOuTMrIS3tOheBntS2NhEb2WRhagsHE3c99upA/2
	Dr9I74I6h0jQ1nuZehKjMIe7qVd8vdbkAqQjAOuYwRQrMOUCelF2O1m773/PfUwQMVULd
X-Gm-Gg: AZFdTZf12ka1f1C4oUGaBhp8RmaKpJiSW9T1uNVXRmoaSvAvqygbRaguWFgGnvVCtzc
	ylcQak4RZ502vXveJPrAn1KKlsQ7DJRcB5rM0ih2g+tqOZEc1WgST+cFBDHqI2VFd7osUHwvcIx
	gWVtAcBM8eDICaSaSlVX7E+lBArQXej/pMIsN5jyjFvT7aAfDnH66L2+4fU8vRPIdxg/x9ueHbZ
	MhPZKhgSFVmgVIhm/xyRcdbVTSbAHA4Sx65vxgdjOfc0UXNTB6qq6bpqdWEdHsWORwx0zNvLYNz
	l8ssSoKFvRU9HJ8qx9+F2l9itlGLCX86Bif9N2XrtkstwOwNMpJxpYnFdyty6qc0HMMvn1XUplh
	2rNUGM30Y5MJSKm3z42IDLoqSYto8VD++VXYlmuSuXxzSmx9c7ypBVU1pVo6cn6pJuzKtGITMNo
	EPbtNObA==
X-Received: by 2002:a05:6102:a19b:20b0:7db:38e3:e019 with SMTP id ada2fe7eead31-7dbcfe72f8dmr908278137.1.1797422837818;
        Wed, 16 Dec 2026 04:07:17 -0800 (PST)
X-Received: by 2002:a05:6102:a19b:20b0:7db:38e3:e019 with SMTP id ada2fe7eead31-7dbcfe72f8dmr908256137.1.1797422837352;
        Wed, 16 Dec 2026 04:07:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm1727152a12.4.2026.12.16.04.07.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:07:16 -0800 (PST)
Message-ID: <058a833a-4fde-4299-9287-d8b2fbf688fc@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:07:13 +0100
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
Subject: Re: [PATCH 1/2] soundwire: qcom: serialize the accesses to the WCD
 AHB bridge
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-swr-qcom-clock-stop-v1-0-7ce09519540e@oss.qualcomm.com>
 <20261216-swr-qcom-clock-stop-v1-1-7ce09519540e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-swr-qcom-clock-stop-v1-1-7ce09519540e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b227ef6 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=2fRGzseHWAjggkbfr34A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=zZCYzV9kfG8A:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: ENTJFpR7qTJX7yYtvbty1tZbaM-lCIc2
X-Proofpoint-GUID: ENTJFpR7qTJX7yYtvbty1tZbaM-lCIc2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX2swz6BdiTyWn
 GQuJ3QHS4pobupRyKwZ3YbjXEZrf6B9mH8ts0BifXzZ1sa64FLhLjnjIjfs4O1aV2Nn0JHydHBx
 A4k+smw2cPLfz9TnPIkZ6Hg069UhgiE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OCBTYWx0ZWRfX9CqsTYS0FAbe
 LYMtWlvE+hF8Ct55F01qpHir5hm/FETOdIYJU0MNjsLctbDmKhmgyz+X9ZzBqxxiezC/BGBe+Qr
 8waeuFZJLWZfIXpafpwgWKl1R9vTymQyQ/bBvx7/n0S4fmNUM92SM7eXwn9p1A6GDq41kHRQnwy
 +91iRppRX/YkdNPzdMYBEV+cqGQrt/t63OGutr99Ix3VSYDCpgIsRS0yXpfbaZB+GqQzFeb3izu
 uxAJRGsY0N6e6CjiK9dDL9dCi7kSo1FEE/26XqlqeBtZg5KlK7VOEj9cv6TbETV9RA/8pHtskcd
 vJIBxtj1mSMQDTAHXoIkNIhj3PqnW8GYnkOt2v42E5UAVs8z7DBm75rWhWK1+5GOnFO8D2/2Fb/
 8S4M2A5ltvNWVHZj40v1gqWAcO8xH6X6KXIwjGFBAqmR2zjPFgXRf14eaKnoZHb0ZeM5e6YAzhy
 V9Vpr833VsHIKtxCwRw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160048

On 12/16/26 12:56 PM, Dmitry Baryshkov wrote:
> On RB3 the enumeration of the WCD934x SoundWire bus at times reads a
> device ID with half of it zeroed, such as 0x120217200000 instead of
> 0x120217201000, and adds a device that doesn't exist.
> 
> The registers of a controller in a WCD codec are reached through the
> codec's AHB bridge: a read writes the address of the register and then
> reads the data, and a write sets the data and then the address. The
> interrupt thread and SoundWire transfers from other threads use the
> bridge at the same time, so another access can come between the two
> steps, and the read returns the data of another register or the write
> goes to the wrong one.
> 
> Hold a lock over each access to the bridge.
> 
> Fixes: 02efb49aa805 ("soundwire: qcom: add support for SoundWire controller")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

frankenbugs..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
