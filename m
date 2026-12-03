Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289927;
	b=RM3f6sYZhFtJyjTbUre8szaPkDXNOTYmmWpYCnkbU5QvlNMhHGCiK96R7rvGBVJh2UHh
	 vPOf5nB12jXiFARW83ZO1NbKtDz461+1AnBns0PFgeKDGOQ/50F71uRuxRMbb/QRlJAEN
	 zSs0u2rqtIO9UuXa5ml0HIwGxyzhjbMIXojLi8x4L8Wn2VMRmImiWiZIpZR+/RYcf60HK
	 RNamOsqN2H8OhnL3hEfOrQUMJRSVn19cUaKVhFw/dQvntULGSZicee57mAnQjnSuU8gKe
	 AYL3rjsBVPC7rK1KK4uulCn76WuUzzYNWs6IEyMyU2zcR58ilq3EvyiC98km7jt10nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289927;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NpE89BCFasAITBqL2KiV+rct8SXaMoxjSlcqCGKD0cY=;
	b=FWh7a2Hjb8nFCtFObHO4I+rgnZ2nTmD2XBPowJIB0iOM51Y02lH1SreRjxn0+koMd4UG
	 lI60Nwvh0T07y5BvawSHkUEe29pK4IfugGCQdVkor/IrjijfxLHhcb/sw6iT7VyBuooV7
	 r6ueXhxkhtbsGsP1VdO3eFAmKxNWn6jEzHur5p3/+yQJ5vKL26SNhGx1Cu5JAMIcw3ow0
	 NTqcubKbeNtDk6HCRv76Kz08BswZo9x9ysqgXqxwC0UmhnBLN0ukjxRavDfn70xvFueMX
	 TSSRl3v0fmSFlC8Sc6xMNv+qm3eNxGHzYEy6NG8/FOF0DDot0SYjm/bGVtCO0Lz9kSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RMAqTH5A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EuI1bbg3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFCE606A332
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 09:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFCE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RMAqTH5A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EuI1bbg3
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kThN607787
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 09:25:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NpE89BCFasAITBqL2KiV+rct8SXaMoxjSlcqCGKD0cY=; b=RMAqTH5AQRarHRur
	zINVIMvL4Dlf/TeJ6uKHx8WY3N2J9v/hdCQo86xRSMQbsrs09MKDew6yYBtcSt+W
	n4+eJI4tgkwrrl+xrAZli+4Funk44h4Rxgw1q0IfXlt7pVcvNsm+Jh7JkMQ+rVR0
	nLyfj7FQ934Q3AOrotq8DbjvL440ZxGfbIp0SmO9ib13O8DmzCWatVEsUfuinRi7
	64Q0L24Cjil+dRhT0IyTIR81SoWor/3DizQEKSo6t7IIuw/8x81RnenCzdmX8993
	qq7i5Wf9d8trBhq1kWG6UsLlnY2iK7faapNxiv6T/x0Lj+mhv5ahyz5rXCuSj1D7
	lHcXuA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdsr1e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 09:25:26 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b0a7cbf164so5300974a91.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 01:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796289925; x=1796894725; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NpE89BCFasAITBqL2KiV+rct8SXaMoxjSlcqCGKD0cY=;
        b=EuI1bbg3uD/AFbFfLg8/oqry4FsfBXxHW14bWNFIno1jXzcMKTdIknNsSBm5UvRm3I
         bndwATBCg8iasRb9ytjZD7JsXfz/0T5lirSemJ1Ziugw+cs6Ewcn69c2fYcoVaKGyTJf
         kMHnd9k1DaH95F/5CXkwKE2gzeQiUJBVd9tA2DV00Z6GtJdTqIr/oCXUFlDMVdXRFIzE
         azz0oMUlTR3vmdAkNtx7rMAGF+hDQuwZrT0TtfjgGN4kap2ofX/vseeRdDX7aPqrymhK
         61qy5veodl8ibwF37OR3GBq/3C6P1YGE1bwH7MaghVhUAMCvjj6UfsOU5ZmaRVYDM8b2
         ea1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289925; x=1796894725;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NpE89BCFasAITBqL2KiV+rct8SXaMoxjSlcqCGKD0cY=;
        b=SiRhEqfL78t3oojKN/MxXrdgHydbGF/W/6uWBEXxI3aG+AcA/qNqrhQ8rM604w60+a
         lvwS1sYWQBWjJJMRpJ5Bxgytop0zaNJNMgcVk+/XOovZG7wJunFreO7nIgdmA0kiFshu
         CaOmxpgtJ2HmeXikxtYJgcTY4dR+xckPdRGbVix7usRBNt/mr66pnh2oaZDxWVvzyKiI
         dE7mj//F/QOHon2JctIo5AjZH7Grq30n5WWhS/T9zlVGPHAQs/NsQuhx3OS+1RsVOTk1
         IRgHZUxAgew9k4rEC4mEdF01TCZNZIBKnl5S9P1culQjrAwE4h2taN8iaQEzLaXgTueV
         98RQ==
X-Forwarded-Encrypted: i=1; AL+hErEp8xnLgzlJ7nSxLaUTmmImI3Aeg4bjxOuifweulJv7s3UkksYuNjNkztNrpWuB+SqKCd0ig6W9IIUN6KWn@vger.kernel.org
X-Gm-Message-State: APuU4Z+JglUuzNOQSyhnC3MENjApd6HS65jKzWAcrRfb9m5o+as10Xc6
	8aU1smZcyLD/pYXmp6hx3UleMptUsX98TQAsbUkz8dEhQvnvT4yXpoC6EJUQvCPoRuIClpMYNlq
	gHKKqel9ipmcOGSTP8PyiRcgT8LXsyYgsYj3Qmobw4MPDu27KPjDT9p0kAyciRcXsux8C
X-Gm-Gg: AZFdTZdxVHSdX5yWJ4lheKP15z6EEKR+kr8fpwk7dBQGTwS1G6IN+s8ncwUPp5B2+BK
	u4MNpHZbDz0UeJkfqs52UcoTFjLnQiCMReWC/2gg5I5MLLzARXTwJ6r5Kaem3cVIbebZrlc/1WP
	D57a//vVyQ37TgTuSuXFUwM2fvqvsw2jqo+i3EwSQJ+4VAW8jTPD+FSTxxgkxx6p1sqJfXa4ZOb
	Pzrh3au9U7aH9qazmiiyXeE6MfuYeeBhSxzgV4g/WldLr1uLl83GyCR17XlXOyU0bLeM/8/3b5R
	Xh31CY7lgMGysMIc0SfksYQymcJHKBewHtOtz5l6zMqMPb51TRBnXIy4fY33nLyYuq//+mvA2kX
	YAItKk3K5HzslaKdnSWkWZ6qTQ/CAdeOYOux+MLl0eh2iYYHUR1RU5wNj/tr5wZ6Y03Hb4k28v0
	4=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3b41c9758d8mr46360381a91.49.1796289924636;
        Thu, 03 Dec 2026 01:25:24 -0800 (PST)
X-Received: by 2002:a17:90b:1dcd:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3b41c9758d8mr46360366a91.49.1796289924158;
        Thu, 03 Dec 2026 01:25:24 -0800 (PST)
Received: from [10.64.69.173] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c78769b4sm3453437a91.10.2026.12.03.01.25.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:25:23 -0800 (PST)
Message-ID: <89b1c1fb-0d2b-48d8-b6cd-0b736f40829a@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 17:25:15 +0800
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
Subject: Re: [PATCH v9 00/29] drm/msm/dp: Add MST support for MSM chipsets
To: Joonhoe Kim <26rote@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261119-msm-dp-mst-v9-0-ca61be4edfc3@oss.qualcomm.com>
 <20261119115405.162-1-26rote@gmail.com>
Content-Language: en-US
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
In-Reply-To: <20261119115405.162-1-26rote@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Mo-RPwnNhP8_DZsF12DAS-tzsjgbvE0J
X-Proofpoint-GUID: Mo-RPwnNhP8_DZsF12DAS-tzsjgbvE0J
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b113586 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=tjF9TaR5AAAA:20 a=9gQGNQpYfaYpqJksAOYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNyBTYWx0ZWRfXx+nS243nzSEx
 ZcyWa/khXUiEVEAoyDZeCgFYmUnKXGuJb+8nWjCyv2Dfe5lkqAx9+ZPqJZow6awI3RA6CQiE1EU
 M+yhZqQxNGjGh1VIkC4BrkIRWGfIIKw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNyBTYWx0ZWRfXwArl9/oPrLnP
 g3KHjltoCPmC+tK9FA5W8PJAmmfIK61K8A+XniJTTgUsO/Ix8mbRvO09NgM3QGnCbJQtazjqZIg
 sm4rYl/D9UzjvU7FWQ7/ak4ewBWwaxFZFn6N8YrNZ45BGSOdd6iSTGefQlSDyBRtvJ0mOX+37EH
 ApZWUZz9Vo6idLm4HYH5bYxD3GavwZJTv7vL5FZ1++t/QGjnFe/wqqv8SyAOYHj7EwssJWmZ2xg
 gAo+K6DPoscxS9arsWLyZzZHxHp0m/bXBZydY5UtQiUcea/Q7HQNs4JyiZsIbNqfMiFb6PCYLZX
 i/orFmrJBQcA54oP6vDOgJWKSYTg3bATblrQsNlQ+wG1q5cNXU3e75f+Ks21XNwPAOYX7T3uEE/
 mH+yF29tvkUx/VwmMIUt2AjKmHKfxRHr1pLxpTKmn38H6uvZ0RzzBuYaYf/IhSp4RCBjyCGnPoc
 UrofQ0iDnsV2ktl1SsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030037



On 11/19/2026 7:54 PM, Joonhoe Kim wrote:
> On Thu, 19 Nov 2026, Yongxing Mou wrote:
>> Add support for Multi-stream transport for MSM chipsets that allow
>> a single instance of DP controller to send multiple streams.
> 
> Hi Yongxing,
> 
> On v7 I reported that s2idle hangs on resume with MST active, and you
> said I could send the fix. I will not have time to follow it up as a
> separate patch, so here it is for you to take into the series if it is
> useful.
> 
> The series never calls drm_dp_mst_topology_mgr_suspend() or
> drm_dp_mst_topology_mgr_resume(). While MST is active the link is kept
> up after the last stream is disabled, so system suspend powers the
> controller down with link_ready still set; on resume the first stream
> enable skips link training, and the payload table write hangs retrying
> AUX over a link that is down.
> 
> The fix suspends the topology manager and takes the link down before the
> controller is suspended, and on resume initializes the PHY again and
> resumes the topology manager (turning MST off with a hotplug event if
> the branch device is gone). The version on top of v7 of this series is
> here:
> 
> https://github.com/joonhoekim/tb323fu-linux/blob/0e73bc96d65386bee31cc003f2e76a2e9623f631/kernel/patches/0202-drm-msm-dp-suspend-and-resume-the-MST-topology-acros.patch
> 
> With it, a Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with two displays on
> an MST hub resumed from s2idle 3 times out of 3. On v9,
> msm_dp_display_unprepare() should move into the patch's
> msm_dp_mst_suspend() and run under mst_lock, as
> msm_dp_mst_stream_post_disable() holds that lock when it calls it. If
> post_disable starts taking the link down after the last stream
> (Sashiko's comment on 18/29), only the topology manager suspend/resume
> part is still needed. Feel free to take it under your own name or keep
> my authorship.
> 
> Thanks,
> Joonhoe Kim
Hi Joonhoe,

Thanks a lot for your test and the patch. I can confirm it fixes the 
s2idle resume hang with MST active, and I will include it in v10. And 
will keep you as the author with your Signed-off-by.

Compared with v7, which your patch is based on, v10 changes when
msm_dp_display_unprepare() is called: the post_disable of the last MST
stream on the topology now calls it, so the link is already down by the
time the DP device suspends. The suspend path therefore no longer needs
to call msm_dp_display_unprepare() and only suspends/resumes the
topology manager, handling the PHY around it.

Once v10 is out, any further comments or testing on your side would be
very welcome.

Thanks,
Yongxing
