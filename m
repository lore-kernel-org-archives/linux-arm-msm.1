Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903475;
	b=ADfLpUCzvolFhz/gUIpijGQmsdlDmY2WgQxSfcH5/wNJSxeCu49G2nGCEA1HrvOT2lq/
	 ORItss3SsnNo63FfW59y3TezLeWViokRbGoU/s2FNOChNXvq1MmlPmjNM+y2NQEB8c4w9
	 K1P6T2Q/2wTEKv5L1m5MA4cWaMBCd9PvEqbX5ziWj2Ka15p5LiEqO4zrNYTzyZUMKd/EV
	 1wGTJNNwVTHJsi9jqZdde+/paueo6vE2jXbdYpcFpzAI3/IuWI0LxUs+5mALtrT2Dqqt4
	 RwLtqXBNAljUwbvvphwAQ4RqTjgKms91RKhcbgMwnE3KfA5vARTi3wXKJxwmS6eD/xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JViktNUq7LeondKZ7GFCAdJWlAtJLg7OwFNPK02Epa4=;
	b=XgmLyAVOQnFk2lyd27HzWa+N/YPR8bDW4kNW3qpsIPbbj/KokWOcfL3WV6LIPoq4PJtO
	 RCM628XFYukgFfrtJKn+1MhGB1B8dJH7+6Gf3YLwc7Nu80qGlJnJq+F9MC11dj/sxE58F
	 OhASD287dEiU5kmGHcJzdoN6hmOpJee9lMCmJtFVy7e+hKm0pSa15cMk7gFvh6vOEBxU1
	 e3ZqPqqQGxq/SLKLk3pPO+rmqDX1BzfHqjzpMWmK6PXBLacmvRo05qBjM+na9oHxvNgPt
	 v43qQ6EO7JuRYl9u1PS7HRapAs1lVqhnSLjh++Oy/15/LGd6zsZv1r7+ocPpTkrI3nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfe0O5iy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ml/Wr8q4";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20278606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 01:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20278606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfe0O5iy;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ml/Wr8q4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0kRhv2820671
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 01:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JViktNUq7LeondKZ7GFCAdJW
	lAtJLg7OwFNPK02Epa4=; b=lfe0O5iycbrRqmYOBUGehcETxeUbDTRdzYfI1P+I
	ZcgesA98HL6Lxyi/b+82FwFard0tnx8Y7x+SZ4ntiyMuQ/goF0U9zdmcvnJBRxZ/
	u0zZ4GsE+gn+l6+k6qioPloybJrYmjYEIREGvZdGIoM2O54+b1BdGJ4g1g7fqxEz
	c8GL3hcT7ik2j+n+x4q1UDMnZc91mhHzsIRJfiEhkS491XzPBhyoOFvaNlJdJf1J
	kRDooGJtFjLNtERQEom8x36Wd9WmfZ8TX0Er9Vbimt6iNQkvKYwq80qxF0OtlY7N
	0GGZNslGxNUil5062HdTT/KQKHQKdgFtov9E7vPGssNnfA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rkqtm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 01:37:48 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso525026eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 17:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797903468; x=1798508268; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JViktNUq7LeondKZ7GFCAdJWlAtJLg7OwFNPK02Epa4=;
        b=Ml/Wr8q4681qB3zotO+remqy+vLQ2Y4A9TbimlpvZqxgmt+hXLfvao+P6w4wEuaUFD
         FSxk//uEUOet17IHEZC+sZ3vBAq17bp3E8NnaLQIxnnyGVRcGwuIGcNWh4KLcDcFa4cV
         GIl09TWUDLYVomMvFd/nL6wCmdAS24jBBUbUBUCF0T03qHK7Cb1XKHOExzQn8nr2lJG4
         ptEe6gzoBrDr89e3mi0M13LePEDfW4aPskTBn6Xr0gJgeBQw9CkuV/8QBvae6kmOde2I
         PmsxkyW+5BqeLdjy0XkLnGsrseZyJ4rpToKzdXB0wYPdEUjZhpDy2c0wB71qjyLSfxk2
         xSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797903468; x=1798508268;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JViktNUq7LeondKZ7GFCAdJWlAtJLg7OwFNPK02Epa4=;
        b=rqSdZ+vQ4X3YHWxTYRnWuXJHZkk9vTvVmNXKy+WsIpQqnOHdAYIOIev6fmbABLO0IW
         tzmO0xOKRkcQH4sabH30uwiGxxYStQVq3meLhaQrymYYXipn/XCMMEAlQK1XRe4aBlW4
         3YZ7kTqfboTMzCWYa9NHFbiC6KYI6wLKFXs+QMFLd3mN85tQrUeFyvIEF9cTPzSyMqmV
         5GYyHnfCalbt4JflCOyR7dgQwE6+IchCd3cCLylNBp38x213l0YWc0VHCgsH/22cyhmO
         aV8093QkYb7Q7Jz/phhCRxuM6NjB9J8odFBa9WaLYC8glFCw9lUbajF7kcGZ9ykw1cSE
         USsQ==
X-Forwarded-Encrypted: i=1; AL+hErEmS2ncBI2sNup3Cgj0sFld1geazwf15JrduZkMlJe/ZQE/zR4D4CdGAsonhXYLj7USCZPyVZuh+BL/L7uA@vger.kernel.org
X-Gm-Message-State: AB4q+uGjMJ3Q/BF+psT49H+KIQWsP6MPpGvueclx/abvGbowuf+UKK1m
	6uPnDWI+9nm2R+GGkrs9HuA9VJGhg4727GWyWhWBoWLW4zug+Tl75xxVUdj+IgVKDYCaNbIf8Hi
	5MSlUqhaeT8OrH312huWbuHoIqKvDQLPcAHMNoys7SvDJLcTt+OAOgal22zFJ/VtCFxLL
X-Gm-Gg: AZFdTZcUHzhql6YcK0JkDgu6+71Qtt5KMXYA6nf6iyzIEYGTBUXnI1NzREUkYt8ty0J
	nnH/uALy55QdC1tCKy0T5y4+TKYcbTnYMWMwceICBkhBvSP45gVAyh1BIHd7LuqA+WdcvjBA3C2
	ZetiO0KG2dlyk8+Vh8WcqgGM3n8W8sk2ifEt/p/bTNcuCZV2DcJYn1c6DHeysX0s7RB80BrOo4y
	Trx5W9MxylH29NUkkLhaMMRe77Te7TxO3lhdKXEJyM4CesAYa3Jaex+LqLB65mltcql2rqqZvY0
	8wGVPmEinoYIsiu9hYWsyZMZIw+NBGU3CwkqaFZOmNOLpalkrQ5yG3djlqyekQSK3ZimiC7zFKP
	JV9i0nBznr264Vadge77eNoiGz9s/NhE+ey2rCCocFGUYLd1QWpjl/5GaGzJnNI7KIyriTPhwRw
	Fq4425XwEo5IBXlU+H4Cxuvt5KM6MylQXC4dFdkmmZ
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38b277ec329mr569925eec.22.1797903467704;
        Mon, 21 Dec 2026 17:37:47 -0800 (PST)
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38b277ec329mr569878eec.22.1797903467115;
        Mon, 21 Dec 2026 17:37:47 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm28865447eec.1.2026.12.21.17.37.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:37:46 -0800 (PST)
Date: Tue, 22 Dec 2026 09:37:38 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: Re: [PATCH v3 8/9] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
Message-ID: <aynUYjbzSmFkGFAQ@YUANJIEY2.ap.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-8-edc3853202f8@oss.qualcomm.com>
 <b5549bd0-c894-4450-9b70-c923865e3ac0@oss.qualcomm.com>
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
In-Reply-To: <b5549bd0-c894-4450-9b70-c923865e3ac0@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX4gChYXw8gB4i
 /Y9oEmQKqmM/PNha/oypjJrh/4L3U/zjEwTISlkneApKhJns2hfxdqWbg9Y1pvCux+XwGOp7K64
 NwrjgBV42xifRCQN26sZZMvfxYRLVyR2v7kvxSo+HdqfY8/JH2jzWCGj3FMpS/tAHR+FGuLc8+C
 45oYfo968zaQX8yVWyLYxiwTECPtT0W5wyavcwC/QnZyLZ4gaQ4QSb+Ytc7NCbzyG4kn6eXKZcq
 hZL3ngbCKyN8SUs1KkPOryUbRb8Dc43jkFjxlF/lYABT3+dZ7P7/WQq2SdcJT2M5xF14vp7Exzg
 oMJNb84OeIxwPO2APIMX7B1w3mcJu0PVD2ySjMqniW43+cMVIk6F7rlszyAAOo1EPINocGD+TNc
 f2I2zsDdwkaj/cY0UjHxA2vJWgH12R2Zqh1KoeuKeCMLuhCgXWL9PHazwIHGdtugAJC6541mUfy
 0nXwqsvdqtrY6BCV8Hg==
X-Proofpoint-GUID: 4BThP3wlZRsKjjkYzWHGAgQ35riMqH8A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX3nP3aput09T/
 asjSnUyOlD0Kgk61e6yMMeVwJq2B9ZMvjemVq7W1wV4uBi53/PwBuUU4lec1jJMF9cCZV3Cccmx
 j1ViF8R2j4HldsiVgRTdFm8tQPYu5wk=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b29d46c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=M9-P3Kyzolqt4rZxJNsA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 4BThP3wlZRsKjjkYzWHGAgQ35riMqH8A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220006

On Mon, Dec 21, 2026 at 12:15:06PM +0100, Konrad Dybcio wrote:
> On 12/21/26 10:11 AM, Yuanjie Yang wrote:
> > a6xx_gmu_resume() warm boots the GMU when the TCM retention flag
> > (CX_MISC_TCM_RET_CNTL on a7xx/a8xx, GMU_GENERAL_7 on legacy a6xx) reads
> > back 1. The flag survives a GPU unbind/bind as long as CX stays powered,
> > but a warm boot skips a6xx_gmu_fw_load() while the icache/dcache/dummy
> > buffers of the new instance are empty, so the first GPU open after a
> > rebind fails:
> > 
> >   *ERROR* GMU firmware initialization timed out
> >   *ERROR* Couldn't power up the GPU: -110
> > 
> > Clear the flag when the GMU is destroyed, so that the next instance
> > starts with a cold boot like after power-on. Skip the GMU wrapper and
> > RGMU, which have no GMU firmware and never use the flag.
> > 
> > Fixes: 4b565ca5a2cb ("drm/msm: Add A6XX device support")
> > Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> > ---
> 
> Sashiko is concerned about races on every patch touching GPU..
> Please check if they're real

I have check these sashiko races  report, 
5/9 (SMMU fault vs ucode_unload on a failed load)
6/9 (sel_worker vs pwrup_reglist_bo)
7/9 (adreno_system_suspend() returning -EBUSY)

Look like here are these are pre-existing issue, need to fix them first.

Thanks,
Yuanjie

> Konrad
