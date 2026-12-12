Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117464;
	b=WbA8A6CbUzgh7FBiBTxo/RgYFnOqo0mO+5s5usclHtbBqVnsWUAhHGpOefX8aXgok89B
	 Ya9x0+hQCpxcqFIn6p0vcU5p5T6wbKT6LTfL/Q7Qb1HIjpWfW3yqhroNlEbD+qko5Gz99
	 nzhs6ELOtZE0FwAyqCHcQQlnbaDgVGE1bndZVMp2TAuN0JLekHLP47gmDHFU5z84AW5Z8
	 yAereD6ChHLsMkximIoVhWThZkemyYCg4FhTRuu6uD5s6X6FU/iLrxs6wUEuWLcft62vh
	 idpUQOaLW/WGHG4KGs2qj/uKzEM0FUNTOubQsRG3/1fPIQQlNFhMAzvt1uRUQ0gVWGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sBFnhBmyKIXQK9xArrl9ySWPf+HD0imkm8qj4BYYNg8=;
	b=b/QD0b2cxlRgWRm146lflwgh4QBA+Qks/e+rGDu1hUth34vkZ8u2Z1CaHYsINEpV8emt
	 iZJr3VNy7iEXoGKTt7xg26jv6ShxqLNScL/LHv9anqpDydrSj8y8+3zn9hvb73+ifHL+/
	 y29u3B0fzSlyLprtjGEOOwtiuBemwZiN/VjmM2D8Ctyzp4GqLfeIPiGAPpUdSfkUMhbwg
	 puJZiTW1qeI0Lt8y08YHh1UqdzTKBwKFQ0/F+5nvoQihPWrZzpsrxFG6XJEKh93ZXhJpQ
	 ZoOWGpMvRPnCdJN0qy4g2olcNkD/JeTyRyflpGPoa05BlE5syU/alOljH9/Vo9k2NUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AxcfcFi9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJ7fzIQx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE14F606A329
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE14F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AxcfcFi9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJ7fzIQx
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaOTH864482
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sBFnhBmyKIXQK9xArrl9ySWPf+HD0imkm8qj4BYYNg8=; b=AxcfcFi9t+P5NKMD
	BUhZCSWM85LHLLyLxJgK7Dp7Y3c45otmHYmKPS3JRaMao0ox0zm5LPOKWKG0MRb2
	BEztybU47IWmVnT68S/1aTuDzwbqzIehd2MUgJsXXQH59l8E9Yx85/Wxj+tP22zm
	EzmVN3PTPs4ML8FpnPNfjUm5xyKNN4mf0feDd28tIPmpAoQnwomr8Eoe2ny8F0zV
	uOaKONDzM9ZiIW5BTKMOcI+bleKu8QnqkZrXKAepyE+1fSHAwKmE89erCv7vqxyK
	+YHxC27kWgWGdo6DH7Sov5KnyCaK3nsuZdyi6bPmuoVhhF4lEUV0QQWlxrDEPHq3
	yXvT9g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9ma9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:43 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d7544d113so44680631cf.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117462; x=1797722262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sBFnhBmyKIXQK9xArrl9ySWPf+HD0imkm8qj4BYYNg8=;
        b=FJ7fzIQxws3Tlq1kyl6FMdsjKKIbkmyGtgXjsHpRBSsZeYBSrjsRBO0/36BoipsqoF
         ip8wRirCOCrLdSdkfSWK4mTXquggV2lKMD6Ev74kALXxZIxUHUq4fJaBU76ByAWpLUwp
         pBLT/CPH3TwKPu511itIPl/+tNjiGF3BwicOBBb79I5DBGaDrkVyTs/WLGP7FFpBxUn0
         WOo3ZRmJmIQHxgKUlfndIVGyi8MnHMjJ/42SK+jz7khss/10uUWOXVb1uWrzNmP9VSsB
         +xIk8QjUeyMan7miK7wGJtCIaWJas3yxyC4mZAOVw+r7/tIUuUCh4dGPGGEdB7XFRqiR
         BBIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117462; x=1797722262;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sBFnhBmyKIXQK9xArrl9ySWPf+HD0imkm8qj4BYYNg8=;
        b=zUb3sNXYHKQgrXiuzUPkfKr5bEmOy9+wJOUxDI4ArZHS454HUydilUh+XlPYFS2eC3
         RjdABhEZtkackswOyM4VYBjiMs1yQFNaYvt3CL1MjKBDbm9Prf3fSbFzdCTlpruhht2o
         q1vzRcMQ1QelHEDZgD13QgTnMiB1tzQiRG6H3cPtOpHZqS6pUtcJ38a5QLRg3yuBwIz8
         aDDjMqSWc/HJltmMMzPPAF3nqikjrFD/b3rhoor7wJn1LvCFmlpv934dwt7kYWaaBndE
         UAnTcAnNGWRmbtfT2j+/Nqz4CmtSlJmhqDRVtmsJCVgK6RieziCMMHiSYI6AdEEOadUB
         TykA==
X-Gm-Message-State: APuU4Z95LZpGTQZVrYXqUVWzMNyWFiUnBT9ZSHXNthhgTvD+MAh7V5cG
	8zgf6lkMDLk6ICHP8KzZ/qbdyBL9AAU7aacAVEOcSu5uY0958MeAbWwdHdKdR03WrsiPYSbKCrA
	1C5EFaLiVlkw2S8geBa8fCgJGGqowik3U/hDHmvxKKuW06rkBVNghtkmxlDZfkIo+JcuG
X-Gm-Gg: AZFdTZdf3tAkpMYOtE35L6lkBH8E9n50fFem07nWlLckM+6e3jdbmxQOMnsak/tURuR
	aq52lcD/yj3eNYPWN8cuV4sK1PYQmHOJHj2CKz5/sSLJZD3UuhJ81smi54B2UU3CHYnDoUaymHi
	01K/PTD8QirNYAxa/F9oVVdiHBRIVyI6RQMvNLdmOJcYmR5iv79kSsTHqlwbFjfzOV3xkLVWdiA
	aQXOZFeB4Z5Ml+1GhOmR6Edk4nadHyx/xIvswsnu2zcxubtrWcs2rlGupxO8Gl/uXqpbsTBJVgG
	2ipGMm5UDSNKx7yqOy5BZW/rQD4UIH2DLf1CdfigXQTCQat+3XycZZ3ha8Ristd68lAISuNJzTu
	JUgTFKVrYyqyc6Gf6DJorgcO4b5K+xoGurqb3N8BDVxyL1a+SDTLCa3JRlRnAODHPW7+oD9KGvS
	RCe41EtDpa15GD+oYVIOKD/s0BoscrxNAcSU1AwaCbMWxdJmSe66aAhk8j6qORrg==
X-Received: by 2002:a05:622a:5c6:b0:536:780e:8f48 with SMTP id d75a77b69052e-55eab59009emr33602451cf.30.1797117462017;
        Sat, 12 Dec 2026 15:17:42 -0800 (PST)
X-Received: by 2002:a05:622a:5c6:b0:536:780e:8f48 with SMTP id d75a77b69052e-55eab59009emr33602241cf.30.1797117461643;
        Sat, 12 Dec 2026 15:17:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Jun Nie <jun.nie@linaro.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vinod Polimera <quic_vpolimer@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] drm/msm/dpu: enable quad-pipe for DSC and dual-DSI case
Date: Sun, 13 Dec 2026 01:17:27 +0200
Message-ID: <179711279341.3092400.16334801773121806356.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com>
References: <20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX8bXVuxCXvFph
 RJOfx9mpiduTtlPeTaOwHkfk/j7oJ0FB1/9sEoBpU52c27ZC5mg/arlAkJZteCOzrp9gmcH5MK9
 GlCsJfg0BtBCVmNv8hDPGIgcckJpZdE=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dd617 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8
 a=jdTPj7A-KAqFjlUyv7oA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: RQ3gJnHVbD5tAJbmTUDvbYnLX4RJnAgq
X-Proofpoint-GUID: RQ3gJnHVbD5tAJbmTUDvbYnLX4RJnAgq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX2edYmeJJJqa0
 mxBFSMYAHKAqlmvDggJ/faNdoGrHeu/qN+k47xENzXyGvmEErhVdwiwIiNXEniM09JACNYROSV3
 BptRYWCMbKY2zJ8cfcrgr1Zl3ZKOBX9wR0h3rX0tZViKohpmwmMtKIS05uHb4ei8pQPNCTbvTlH
 8Z/jbFBH2CkldIYfB+UvTAdbHx7b13kJV83FxAakCTZfec9emc1lILx+LcSQv/9JdCMMEvr3Qqf
 xc3id5XUqxMqNFs7vUJ3UnQgE7cWttQFGqTL6NpuP0aWnpFMpprEK93BqD45ygVFOPa6xkbHrzY
 9OyiEj1tDoumoOUaIjy3BEVfKuHZpn/l8jLyHhVyRuvQg9A8ceZ/VCc+yQoblCS/3ttGAcgSOEH
 8S70xH5oGLqULSAvUMjw5QH3cikt//8SXiak6bKK5/kX2DGtnFNCh+FlajsGOpKUAx3yaiBXiLX
 WU+JVsb0zp97FUcBW4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Sat, 03 Oct 2026 03:02:58 +0300, Dmitry Baryshkov wrote:
> This feels bad, but I ended up picking Jun's last remaining patch and
> reworking it until it stopped producing issues in my hardware lab. This
> patchset is based on Jun's v21.
> 
> Jun thanks for your previous work.
> 
> 
> [...]

Applied to msm-next, thanks!

[1/5] drm/msm/dpu: don't flush a legacy CTL after its interface has stopped
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2e1f5db7e841

Best regards,
-- 
With best wishes
Dmitry


