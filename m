Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570637;
	b=CzVySzQ60p60UTGqvAHOMgGfj7ohW2OzMVtPrXUdwtxxWqB2f9KytIvSpR9K88uF8QtS
	 y/pTF+aWtaC0EoYPiZuntikMF3yHca/8Cv17KLeox/iXFz9nbyEgc1tZpGVsK6FCIrcup
	 7bLPWLw+G7ti+wkLWuf5jXXlRpnlTAa8Wt5L1xgyHcwQfdfH6iAokp9IeI3YUZwjmstjp
	 xw5ZOS+9dNFync1+kF6PffORIFWHg4NwImmvJFQ76xGpNU7AuSXt8dLaIHP0lxFrNtrTl
	 d7WvlamqmnA6JIud6G7JYwrQGt6ToS0ylEtI8fjxYnr49C6SVkMyVvGCxF8P94qPLbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b/Nvec9UoqTqH1h/m2z5UtraSVWNU3accubroG8GYWs=;
	b=3awdutNGCwi+6bq9db0KGH1F04zXtf5Z+Y9WSQjK9DF3OoMosNrI+6n89583mVyuVqTw
	 GsOBP7AQoHTQsaV1ty4BxVBowKwjc5SH+NwvADB2NwOo+ZGg/rEeojqb+Mdug7OuXWc5i
	 Amk1iuQOwE1TkXqN3tEIn8S/RSST55+Q/uZ9UjBqxEJaWcyYy+1Ub9MUzZlgqB+tfy17M
	 selmhKVCFlC58SSWi5QKYFHJz8LG88NxeDT7TWswYcXy8k0mKfFU60xr3ycGrExyN/hOQ
	 xnj0gmz57Q5jXnaWxPP0/5FGfUEX82mabFVr7XcsJE6THmEnGk9Is2UIxew/bUQ42tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ELgntrM6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ia/NNWUk";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A5A606A682
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 18:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A5A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ELgntrM6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ia/NNWUk
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBcqa185661
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 18:57:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=b/Nvec9UoqTqH1h/m2z5Utra
	SVWNU3accubroG8GYWs=; b=ELgntrM6eXeo39XUTEvGf8GLVw19E8uR8ZNHF5lV
	ytRfE4CSTyU3ANGkU9r1YWlGTCZIp0OmchSU6rdnDynxRgj7egFfOUHR4RoqGoOt
	BIRZuxXSGStftvFJU1z2fLaEHql9MuvmFJrZmhLdBAej6TvYrhY/MyUciHC3EvYt
	C7yZbScl3TCL9KIE0LzxrUiWa5V1y+GmufMK78HM0b2w6mFtTEMvHT82TVVv5QkZ
	TbWGn5nKt1E/if7V49F1DO+MkxE4qjPONvB7l6PT3zJT7HG4YugnsoZKve8z5ewh
	NQw30iYkOL5B1aU3h4fXKDj04abUPUDpye6FGZhA4YZDLw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kpa095-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 18:57:15 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b0b5cdadfso1318631585a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798570635; x=1799175435; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/Nvec9UoqTqH1h/m2z5UtraSVWNU3accubroG8GYWs=;
        b=Ia/NNWUkdvUIUeMcpNN+i96ijMQT3yiGgixH14Bm4mnLChp7dB0f83FMH5AGl1pdVw
         ronsjZUpFjp5wr4KAg2vpu0VsWZlGxzDz6rGNsse53mzrC9Tpvms1EqJbASbddjuQ4pU
         Wb4QimeF8McBxVkSAoLP9UwSREkwn6xLJ31XrfXSteGvQgRJqPZZHUCEs/hb8E1aH6lN
         gkEcsDPPjIapvzK8+CLyLjshP+7tBbtH0nC+JnHOGyyk5K+zSS0jpqvRwAc2kUjpa052
         inb3gpnLUlGax7UqKjkGWsK7fTQhNfC9sKEqVeRMOX6jvCO5eXX71Fy5/vpBogYkscl1
         ETig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570635; x=1799175435;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/Nvec9UoqTqH1h/m2z5UtraSVWNU3accubroG8GYWs=;
        b=mSc7Fmf3NmfLvrW9+CITycmYRxmnI7n5q34PQ2DZtAWEZhOB51AlpSk9RB6AW+e3Sl
         +q5Z5DpeVUciHaxFcKw809T3yEPaoE3cUucBC9oHwk80BYKMqC3y0YSrEKYWbA1UW3S/
         Oes01M1H6m5XhZVKh/5GYuF/6ZD9ODZXbUWlfk+q8gspOpJWE1V4oHTfCxD4ZEz4MeKR
         l1Bn++GHXhA9vPp74PMajqQo4PDLB5RJBfHa7iXN2W65CHOhpIcCxAsxgPHozsMHlxFR
         aMA9dIYbd++OmulY41weNB97c0fm5YywPqBqGHL4z90GjYgAawuTX9LYdozARXdBV2YZ
         dWpw==
X-Forwarded-Encrypted: i=1; AL+hErEHXQvMDCjUtrS6us6FzoB8xtX8ONEdLYq6wbiIMjAZepF2NcvIzc4x5/35oJe1WCxHveMe4yIcwDB+ZMvk@vger.kernel.org
X-Gm-Message-State: AB4q+uHCrs82qMRghizaXtaApjHpnqIKJ1swpyPZtW3PrjtHNql2nZ7x
	joQUbxunpFVXVQCyetsHh+8IfKqzBtHluo253DoV5HtxRfUpFl8yJRymHBgiRdDQ1fN8ljSzGVY
	DacAEU8Q8XUrbPCAhUvkKD9igst7iHAGPd842gmr69t91nwkNPS0HyENb4UDZT/cF5qzd+x9v2+
	eRndk=
X-Gm-Gg: AZFdTZd+ENlmZ2lvMAiogf8CgCcNTsyAEMMqbz4sNIqW892quuFUy64h5SfPXmGGPCD
	pSyhVKGAdCvqEzt4aXDZOk5UjJOTXGzOClt8YuUJsLlyDfXy/+jo+rGgnigJZFMs6jD496qE2ip
	e+ZuS+OgTCYA8h5Z6AN5fbtdtJUKLBrUQbHH3zgnfRwLdMSqrByqwZy41iualQtP/De7TTSMMl7
	cwksPLSDZ/DdVKgC0hblZK5NUxLeVRp0/bu+yX2rtbocwNvX+bb5Q6dRgvGfpx4kaqlRy3gB/Qi
	33jus+6+zjaSL2PFMiogveW/CkpEYOfmaYHZ+Bz+bS6uYx3/aiCN6YgN0ijUbvNfeuZYjvyFXHc
	lQM6nYCUE1RxgFrFJzshrXHC71sj82mSlI8GIkMQCpbnLim7C11D8LVIdNBfK/6EhmnO2uH++zU
	ApvSLlp4lmeEmRUYST8kqLkDc22jidleCTEJWSXI7AhDUzLfNyp/WpTzMsUYQxLmWaDwclgDhx
X-Received: by 2002:a05:620a:44c5:b0:94a:7620:2b7d with SMTP id af79cd13be357-955a29245d4mr3834583785a.33.1798570635275;
        Tue, 29 Dec 2026 10:57:15 -0800 (PST)
X-Received: by 2002:a05:620a:44c5:b0:94a:7620:2b7d with SMTP id af79cd13be357-955a29245d4mr3834581385a.33.1798570634908;
        Tue, 29 Dec 2026 10:57:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c49db3ec7bsm43876571fa.31.2026.12.29.10.57.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:57:12 -0800 (PST)
Date: Tue, 29 Dec 2026 20:57:09 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: arapaille@atlr-engineering.com
Cc: Georgi Djakov <djakov@kernel.org>, Brian Masney <bmasney@redhat.com>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org
Subject: Re: [PATCH] interconnect: qcom: msm8974: Don't send RPM votes that
 are refused
Message-ID: <xnm4gcmd4lzutslfpabkf34ah2owzbs722r4fponjmzutsnj6n@lz5xkhvtsicn>
References: <20261229-msm8974-icc-ap-owned-v1-1-d28ed9935973@atlr-engineering.com>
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
In-Reply-To: <20261229-msm8974-icc-ap-owned-v1-1-d28ed9935973@atlr-engineering.com>
X-Proofpoint-GUID: E2Me5rW7yMKwM-wlsMzpQryVivHV3r3k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX+3CxQg+YYeI8
 FZPgmI8DA9OBPqmJwt6SzX+CQWZyIVF3tPwS95qBfiWi7qi2T/bNka37W+Vs2Noq9sopoU1FJpJ
 RCJJVHanf4o7oi2CfxsNPXv4HITXrq0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfXyvcETqewfrUy
 lebntd9mod224TH46ARZ2crrrqsebFksQghqYhHjBkTo8vzIYBoRnfOiWAjLnOuIrnVw6q6ior/
 UUVeKFip1/yttIlioo4Y7JwU/GtsWZQY83zoi2mAlxCSFxswB8vrVaBqEGiBYD9mZWl2y8j04Ms
 5oTtXWv4lnzm0ucSSsF0enSO0fA/MBuszvII7yvpg4CWhala3pMfjFC4XH6AtjGG7lt0sdWzpRN
 hDMiurzcSNk6nmqsNILkhjA/V5TKaSdiAMmWyjsdhvFqLIKqiNLf1mmo8VMUiKn3Tufv2mV+2H8
 OR52A47ciBU3heDOAtqNp2Iq/y7j2jgawfiLr2Qh6TCEd2r1qZTt2HvuoI0nIYcXU4Xt5KJ+ogX
 iDvD+msDOfoqL6LOeJk1T6Pqmp9R8dYhVyfdhc8nabErYklEgY9I0I3Xtp8o65xoN3s2RFPSoAS
 nkcHTUAg+izl1nMpETw==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b34028b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=Knk3v0qlAAAA:8
 a=EUspDBNiAAAA:8 a=hSarwZp9rJfgMnnStmwA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-ORIG-GUID: E2Me5rW7yMKwM-wlsMzpQryVivHV3r3k
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290075

On Tue, Dec 29, 2026 at 11:54:53AM +0100, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> The RPM of the Fairphone 2 refuses the bandwidth votes of some nodes.
> Each one logs an error, 20 lines with the GPU enabled:
> 
>   qcom_icc_rpm_smd_send mas 6 error -6
> 
> Most of them are programmed by the CPU downstream. Mark them as AP owned,
> so no vote is sent. The others are on the OCMEM path, drop their refused
> IDs.
> 
> QoS is still not programmed.
> 
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

I'll send QoS later on.

-- 
With best wishes
Dmitry
