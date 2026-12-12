Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117504;
	b=12jX+27/S/Btm9pb/x7A9pDCtZxKqtY/BOjQbUBSOr/NN1DlXZCwyDWAtLmlq6iF1HoM
	 NrKx30WP63CFqqHirbMyZBYyq8BWEgPWaGHhx2wwnihXing41ilDZx2e68xX4nhJadha3
	 yQkVFHNiW7wMJJQ/98xXRvRVK/hKiDzarww6PiZ6Y/TZ087NU13h6+U98yv0wilfN0B+m
	 MxkrrdUpOdo0MNfgW0+SlVzMt4EmDWUHp14R47f16Z69GHGitp385HCqLK2jOd/wAj/D9
	 dF829o8rHsEY9GV8l+7fiznW7f2Xj3xuprtR9f+e8k4pbIiuBdOHbeOA8nC4HEH3ZOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ijBBmr6Mu9lYF6vnuwL8A9SNpyVoFqCJFNfusfa0MfQ=;
	b=TUA77/2BrJLOFPKjVXqYSMJuwS/kj0ity+7XDFDrLRuWL5nuJNkn74glWTfwOTf5kSEE
	 1ct9wEsuiVT3S2tqTBaGMQquHTsJiQxAw6sv4zbqMBXchoKX7Hnl0bAXOsGtJWVUTAHWn
	 P0xxor7wym0AdoufQrhu6guaMIAQ85Ocw0S9Ga4n6doUu8C0z0WR3z0u2Oftl2ALeU3lA
	 /1fWKQd7gOBTHe71wjbCkHH+2/BE57EpE+qt+k2f93fuD952iB/m7vDCpW7em6MtcisaO
	 Vk5pRpxTrXYqLrtMMhvLDmQvozvPE9ODXYslSzxdHNehxi3BO+/dnIQ7V8EZ+lt/x5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eIaLKKBk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="RX45/WS0";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340EB606A68B
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340EB606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eIaLKKBk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RX45/WS0
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbYee2777538
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ijBBmr6Mu9lYF6vnuwL8A9SNpyVoFqCJFNfusfa0MfQ=; b=eIaLKKBkhzk6KkWP
	Qvnd66WD33hhQWVQapTWc7TOr8dCYzqOwmHVj2scR6LFz2KIZoV95T2V4YBm1ZkF
	49a5aVGRcO3ms9ZuKPo7duEo+V+LJkaeZ/uLpEfCTuX3v6YX3C8BaLAf2079VIGP
	rSntFj846114saWZ7wrerfOOY4KT72K0CBsCP0RSNWs2HCP2ZHSQeAjmwSnUtkMo
	ZHzwhUlt2vtlOhli9VMK3dQLxA4mNeuNljvH7RJhbcDYOJepSphgnmrfpvNf1B1m
	Si0ZEDqiME7rgihFNmwvVRCOz3UZP5xWxDcmprM57U4Qe8lQLizS/kuubf+tlb5w
	Q8ZXtw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqsm4v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:23 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53639e47be2so40146851cf.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117502; x=1797722302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ijBBmr6Mu9lYF6vnuwL8A9SNpyVoFqCJFNfusfa0MfQ=;
        b=RX45/WS06QcEuAQWR0xNIx6QSzLcVguIilvP67IqczUCY55gROL7FzXXf/H71nC11s
         XOm+NAy6IiXVR9VGlygyaOapbWl1XOLA3niOU8zhnIwZaTD2jJuu4YkPQuEGZOVUVDUZ
         L0K+LzsOqOO4i5UkYsn4UsflfeJJGqsEVLefllweuXLjd879yDH07BopapVOewgk2+fJ
         JIT+O1owzQmamQy7Zt+VvwOwcwqsbibfmgJSMlo5q5IRC55Y1pCml8SAL70uOvtQFOxQ
         38jSJSdjKGBs5lwzugUS9LZA8R/+IZsQaSEpJBJh61y+UsiyMQRMa8rvgrxMQbjYv7CD
         EcTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117502; x=1797722302;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ijBBmr6Mu9lYF6vnuwL8A9SNpyVoFqCJFNfusfa0MfQ=;
        b=CqT4Dfn2miTzbW6YEb1KSmovyX7k1eQXmQRsqp2OxCzOWM2vjeWFlnP2nepykkCxPM
         KZtMotQlhx292dtet1qbuwEw/ZE7E128GmUDL5ussZU0hXXh3uuPT/XuY71JjMp1dKiw
         FSxImUyBKisZVnds3y5aLVwknO7tw4vY9aUlwk6Ucm/UOjVUVz5do5Jwge3gJ2wr25xT
         SRftDCkyWWHPNizw2bg1zc07zV/+nAwcW6fjrKoImQjtQKMLzpqoH9Gu+GZUSv7+qyD4
         xW+rgv4TjObvQZ1mVGWSPnzoziYc5euxifR8XiF9912y4aK5S0wD5ElqXrHtYM/MTf24
         OQyA==
X-Gm-Message-State: APuU4Z84POgB8tGMypEVt8Iea8FfkF9FqcDYZxXzd9eoQotFMdiwddPY
	iEjW3XXh2DZCX/4+AgtC3a0wNdT/yzOIyIJsOA9eBet4f9GCOjcSXr7L3q1d3rB3/wRH/wIvYLP
	tLjLnU2cpPzd5ttCz+E1I9sWcK4e9wO4VbDn1NUNewLKJ91vc9r52iSMRsxhgvYL9HcYE
X-Gm-Gg: AZFdTZeYhtnEfkACV3QC+HWYQfY/p4zdqQy1EnqgRrK/SY2zD5M6sk6ktGbWyhVqNiw
	dhFOtMeKwPg49+TeB3AC7SoFBP9JJD0qbE+ceZpu0oKteSHWC3TGpN2ntcevlAnHjo+500xrGKG
	GM8aky+LLuD+iAhm1CkYw6KhIfhYgkC/GVFg08rpDnBhOKT1JZyKHG6oyMIqWOCjYAXMljbLc/5
	8zWXIhrDmwDCPg60WfFSpn0IlvCGKpmcr5V+AXdJ2Vk5xq6DTbAVaqPjOKrP18/jS2cSKI+zvn2
	DG/F7ClAgU6h3pIl0PvDfygzjiMvv4rJvxcI4ugAt86hAJTqkHj0ZSFAQ7wUgQT4/xd5NmOSm7K
	aoKZ8Qt4MZnfEUjnDAJ85hxoH7GqmEQlWPApRKgEAXzQmjNv6CkQIrHkOCKNR2ooJMP97L4QPfP
	JaixYbjugA1SbfbDaMrINWLprxFCddYZEZ8zhMQ30/DLzPCyl1KqtZGJMIx20FLQ==
X-Received: by 2002:a05:622a:353:b0:53e:82eb:c111 with SMTP id d75a77b69052e-55eab58cbb7mr37379121cf.36.1797117502294;
        Sat, 12 Dec 2026 15:18:22 -0800 (PST)
X-Received: by 2002:a05:622a:353:b0:53e:82eb:c111 with SMTP id d75a77b69052e-55eab58cbb7mr37378781cf.36.1797117501874;
        Sat, 12 Dec 2026 15:18:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm/dpu: sc8180x: restore dp_phy_intf_sel on runtime resume
Date: Sun, 13 Dec 2026 01:17:42 +0200
Message-ID: <179711279323.3092400.3407711528181610553.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-drm-msm-dpu-sc8180x-resume-v1-1-a6201f43136d@gmail.com>
References: <20261124-drm-msm-dpu-sc8180x-resume-v1-1-a6201f43136d@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 5FrC7KYkusKKpXuxyH0FoekbP5ndyvF7
X-Proofpoint-ORIG-GUID: 5FrC7KYkusKKpXuxyH0FoekbP5ndyvF7
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1dd63f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=e5mUnYsNAAAA:8
 a=8zij-UuuGwXvM3LG414A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXzEDkkUVX9/Dp
 58bP9PH4s9QCvRmFELwAoo3PBvuLKeeeHpYRGrpZhDRCfg2deFb4HES98umGQX0sE/aM/Z23Q1n
 MlqAv5hsCCYg0Uv9Seg2x12LAjPQqLs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXwDNsV9e94lJC
 HkkHnBIfDWUF1KaGlOGMxUDrn2yx7oprcZ4ZYPf35wt1z1pB++LQX3jXvRLM/UXdw07nIxCNzKK
 7cUQQ+gMGSIoilnFwgHmXF1aLPee4Tojn0bVuq6J+n0D6o1yUdVEfx+wh0ch6RvNishs1F15x+9
 bjg8wOBZvWfCj5wNn54MuUWWzrawIf5PzdZ7R2mq/3qtSoSzM05KmdReL7km6Kd+YEx1QWGqx8Z
 FlhUNelvJ8aK76rRH0+z+KG4uCiE751O7wBD5Xet+1QcO4nglUN2fjyZ7dEoWoyuKWBSyIVUqSm
 XCQ7hyR/XTvizpBEkD6yeV3DKtpq7rW0EuZS066nYxDCiIHYGPBLeSBqWUUeQJLZNTdcIqjL8Gz
 AwS6/ilU8F4GI2p0ioDYcwzEtBkx+Fc7UMnRnJWQXZk8b03U9HihrwEfcK9dEJrhMPGAFEAsfxv
 HISvG5VK5DZBPp1eC/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 24 Nov 2026 23:46:52 +0100, Robert Ijtsma wrote:
> On SC8180X, MDP_DP_PHY_INTF_SEL is currently programmed only once during
> dpu_kms_hw_init(). When MDSS/DPU loses register state across runtime PM
> or s2idle suspend/resume, dpu_runtime_resume() restores VBIF memtypes
> via dpu_vbif_init_memtypes() but leaves MDP_DP_PHY_INTF_SEL reset to
> zero, misrouting eDP/DP output after resume.
> 
> Factor out dpu_kms_setup_dp_phy_intf_sel() and invoke it from both
> dpu_kms_hw_init() and dpu_runtime_resume().
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: sc8180x: restore dp_phy_intf_sel on runtime resume
      https://gitlab.freedesktop.org/lumag/msm/-/commit/a344ff0f2e18

Best regards,
-- 
With best wishes
Dmitry


