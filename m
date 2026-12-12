Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117470;
	b=k9L+s1wrRh1succUnHiMFdAhjjxRaduLAjzx8y7qq7XPKogjKDw2/KZ8Ia/STSsdLgEQ
	 Qlw2uBRb3g8B0FfDzsPqaYjbVmtG4yGUneV9BdR+/ODxvzAHKtSeWtXZtjTb3ZS2W1NJz
	 40kBKnk6VbCjOGAMwBavvDVQuLdDe2OE8qnwtc6o7IRr8L0y4iA5Aahp0JKXXxXAT0IU7
	 V6zeSnCYnjBvKZ0pADcMdQ/B9ed3E3t3Gsf2abOFQ5paCJtdK6RoVG14iaQQS3a4U67pK
	 9/DpZzWkEDPoA3sd99hZqG7a7Okf5iNjhZkNvhzt+56xtUqLUYQWA3oyDIPi7zs/50w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1XO76aZ8H1FHB0k0t5nx63UzZNcbTaz4dW5uifHvnFU=;
	b=v8Eis5jyZ4T81iLg/igmBj0C4cv+cFCg8Ir9BScZtB4w10q8Xon9jVfhx9WDg0f/SxG7
	 Xk92WRDcOiNOzjhegy30ByYtxSUkvDEVWXyObOMJe+/egzJNcCBx8lpRuQO8DUZfmWN/8
	 q5b8LwxrnGbULF4rv1WvT4+dRiS54j/g3brt/wQaMfmzPv0h0rq3jBuzQdTOIrdCEifJ+
	 ECNEnvuAEgUnyxLNFkaUz5f7OkFrLmfleEWx6rWu7JIpU6YQRjjqPEQeMvXlOwmtdt0Iu
	 72KAi/Hf6chtVjVSHcOAbBmRqhQBFLOPC+j6YxGm0ooUFv2vJ+nUtVBO8mkKoa3Tp9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QnHVjK3P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jv3I9T7a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89780606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89780606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QnHVjK3P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jv3I9T7a
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaOTK864482
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1XO76aZ8H1FHB0k0t5nx63UzZNcbTaz4dW5uifHvnFU=; b=QnHVjK3PpoANy80g
	/JQoPIz2NYBY00AYe52t/kvoz1NTSgYGhm+py7tayS+ncFzfp+qJmZzpHjn/OA4B
	kjrnKuK90rRoxlKOsQt9IEBsYLzCxkMIkX65E3o9hPRtLFUEIDizLbvkyAdFYghV
	u3LkDij3lddHhX2joCDgl82SiviPZZOLFqIEN/Mn4/BEb+6RNCuhjFh12I/6/HnC
	KqOm/H4q1+3F44M2NuK5WxQ6mfXBGbagnPkssAhclbfLpTwfF1Fp9B3iS4YWI4hJ
	t1/7tEyYphj5WuRWwr4H73W3pB+9OhJYxH7YoQI0sJkfGz1wY2+2zB3lnWAwtU9s
	C7WibA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9man-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:49 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e6eed6e76so62487441cf.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117469; x=1797722269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XO76aZ8H1FHB0k0t5nx63UzZNcbTaz4dW5uifHvnFU=;
        b=Jv3I9T7a5nvfTs6tUFWy2f4h045NlyBF1d0jYjJKwWdJbECTz3Vqb1ukI4yTFDZ4Xn
         q5aZIMV+cNp0rKaEOoIvFmYR9+xkKRNHL1sczfRAf0l7yPzbMWE0lBDyWsONy/RV8dmA
         ezhoTtRIwOyjWXu3s2hxyietzbRMJnXo7DGlXkXI02Y1M5jOzCijXrXlQUztXVNZise2
         XuaKv7yGf/dmAeMWg+RIgLENwJBxjDL0NSDFm0ART5kH4yV5LMs+lvfUhS67kX/Nf37H
         2Y0/95J2dlecbIe53jlphbL94v5sxlj/6Zci2qdAZSXhltcvwDFsqkWAN+6AnXQ71lDd
         023w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117469; x=1797722269;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XO76aZ8H1FHB0k0t5nx63UzZNcbTaz4dW5uifHvnFU=;
        b=NWyzSim9tU0qHBOaPNerRGDaM0ypQcrfHybzE8hf4ceWXYDYpVsJXSXbObFxjmG91Y
         VYmT6L9BVE3TVXVhz/M7dJzPKkxrp1998vEJYFviHVzX9S5Ps7ihEm1Xuhat5OqkJL/A
         Zqs1KAXQQ62Q2neoZ2+RxQE8tarsH6fy6PZ3Qw0KGY5crIhXUkwiS3Km4OGRbaaRBWLD
         mVXoTvkl1IKlD+1C7ggyklx6Lu1Et5ezz5AKPeHBSByBcMyT4WYcWeNjLMLSL5140bB6
         HC6FsPzG8xhsr5g31KlPduJDmqzKKbnbbcDbXHtFGFxufshVWneZ4xgOfdzKL4+9VEfA
         v8uA==
X-Gm-Message-State: APuU4Z9i76m4xQcIZupyZxda36dJBhb72N+KHT+AmMYniZ5vDQ5Dhmyw
	XmWIGnvbyUmX2E1jpSfb+UgaKd8/Q5pzMHCzXYG0vEb/9kaEusD1Y78C+Hb0V/K8qecET5Jjtdp
	NCDwlGQZy3Xf1aiWK6w5uAjSKPd6mQcxW6eUit8VxejCtj64PHdr5ixPbPbPgivHO+QTu
X-Gm-Gg: AZFdTZfIORnb0J3xVKl8btdNWvuVD6E5ikjoTMGcnEt5CofaUljqFnJG59krg0HvGGe
	nC6Mq/2B31/MFHAAMVVPUX4bWchVnFuNBesipMjl9X5ESZFb6Wcrb42TyHlyf/3qK6os24LZD2r
	4lw8aNd7AAxzGrQbmq0DeRuFWuYUmwGinwhRj+DphH5FvoVfXed6Lhiz9Tf72o4GvZwyy1NBLRJ
	vwbxulzTYf0sdxJB6uINjSDpM3wZJBWiUF3cBf1KyFdjfZoJa6/fTzEUe7EI7qqqCN0bJoncdz+
	u3XhgpyAV22wOTxY5oFKCz4VZfHlHrIh9w7QaTkMB3pJ01S4xBLtDI1+apVOGEtK/a4WzyoK7nM
	5gXxpvTGtFJblE0SjQZ6o1pv9MAs6cOIIbhcdAdkRvoGM4IqVW5k/UeJYTvTI5GKv/QiXI0nQ/k
	PdE/go0RuR7cQAertn5qsxqPmxrAxt4+RQFvvLlRzqnamvPy/a4Iu4CaCnjY7F2Q==
X-Received: by 2002:ac8:5fc3:0:b0:536:d47:82 with SMTP id d75a77b69052e-55ea9c99741mr45139191cf.10.1797117468668;
        Sat, 12 Dec 2026 15:17:48 -0800 (PST)
X-Received: by 2002:ac8:5fc3:0:b0:536:d47:82 with SMTP id d75a77b69052e-55ea9c99741mr45138721cf.10.1797117468224;
        Sat, 12 Dec 2026 15:17:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Archit Taneja <architt@codeaurora.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Kalyan Thota <quic_kalyant@quicinc.com>,
        Vinod Polimera <quic_vpolimer@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 00/14] drm/msm: fix the error handling of the KMS init
Date: Sun, 13 Dec 2026 01:17:29 +0200
Message-ID: <179711279325.3092400.13635867136347554963.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127-msm-kms-destroy-fixes-v4-0-242b0a3f8e47@oss.qualcomm.com>
References: <20261127-msm-kms-destroy-fixes-v4-0-242b0a3f8e47@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX+R35qWs04n/U
 GFM5moUH4MVxE/gjOET8yFhbuUpuCtFMCZ+vQyvDIPhPOThnZ5UbO7H1wPayE/oHh526q1Ix/DL
 bhQSrQSJDpBo/iez9p3IcFW3ifVoYZk=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dd61d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8
 a=37jTGJZ72J9X18cSg4sA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: DZmkn3wNN1NjPjsBFV2cwBk1mVH06dfm
X-Proofpoint-GUID: DZmkn3wNN1NjPjsBFV2cwBk1mVH06dfm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXwMvENDuIByP/
 NfQsaa7Dhtv59RFjFdMY4f7TRi83CubDVyNuwIZKup87CfgVoQF1ZzU2A2ytpsgdc+Ofd5HVJtU
 wb5EjsSX0T+Iuea7OMQmaw8Ckz4ig/SXXsrssjAVtrnHCR/D7JGiZavNPrQKCUcvleGks1wVUan
 lw7rNMGapbixdvMPLze6qJ71hQo8PYjpdKwNWcuOPbadTgYHyiw6b1fqYGSzN1lwZbhC8fbw24+
 T9aogEjCBfsan+DU3wquIEPVSz4bYYHyAdeDi+obvVEtEdcMvM30p1Ldzw1EoISVVgb9ZlLriJr
 nVD/ib439Qz6YjtnXcI69qS/IfjdPiDTETd8ARkjm2vw4h+h/dckmsb1AhCs2FGsajK5zUBR3E4
 zN/h7/MDqchwgSb2HeADr7804ZyhyCk4pgxcorA7mw4Mi5JK2jwl395SKCBEC0hKyfgHefZ8z0g
 RXxDD+QQeeCWBr9Z9bw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 27 Nov 2026 21:44:13 +0200, Dmitry Baryshkov wrote:
> When setting up the KMS fails, msm_drm_kms_init() cleans up by calling
> the ->destroy() callback of the kms driver. That makes ->destroy()
> responsible for tearing down a KMS in any state, from "not initialised at
> all" to "fully initialised", and the drivers get it wrong in several
> ways:
> 
>  - dpu_kms_hw_init() and mdp5_init() already clean up after their own
>    failures, and ->destroy() then finalises the global state object a
>    second time;
> 
> [...]

Applied to msm-next, thanks!

[01/14] drm/msm: fail the snapshot init when its worker cannot be created
        https://gitlab.freedesktop.org/lumag/msm/-/commit/25d34a64782b
[02/14] drm/msm/mdp5: forget the hardware blocks of a previous bind
        https://gitlab.freedesktop.org/lumag/msm/-/commit/965f689d1d5a
[03/14] drm/msm: unwind msm_drm_kms_init() on failure
        https://gitlab.freedesktop.org/lumag/msm/-/commit/cb59a53567c8
[04/14] drm/msm: order the display snapshot sources around its worker
        https://gitlab.freedesktop.org/lumag/msm/-/commit/25018d976cc8
[05/14] drm/msm: clean up after a failed msm_kms_init()
        https://gitlab.freedesktop.org/lumag/msm/-/commit/95d4b0dd0d19
[06/14] drm/msm: let the kms drivers clean up a failed kms_init()
        https://gitlab.freedesktop.org/lumag/msm/-/commit/6ed71d88730b
[07/14] drm/msm/mdp5: unwind a failed mdp5_kms_init()
        https://gitlab.freedesktop.org/lumag/msm/-/commit/525d702a3576
[08/14] drm/msm/mdp4: unwind a failed mdp4_kms_init()
        https://gitlab.freedesktop.org/lumag/msm/-/commit/78f50aaf3d28
[09/14] drm/msm/dpu: don't tear down a failed hw_init twice
        https://gitlab.freedesktop.org/lumag/msm/-/commit/1d856f1b8a4f
[10/14] drm/msm: tear down only a successfully initialised KMS
        https://gitlab.freedesktop.org/lumag/msm/-/commit/1dabe23f94ae
[11/14] drm/msm/dpu: clean up the self-refresh helpers on teardown
        https://gitlab.freedesktop.org/lumag/msm/-/commit/5d873089cc96
[12/14] drm/msm/dpu: unwind a failed dpu_kms_hw_init() step by step
        https://gitlab.freedesktop.org/lumag/msm/-/commit/ab9c6c7c9267
[13/14] drm/msm/mdp4: disable the vdd regulator on teardown
        https://gitlab.freedesktop.org/lumag/msm/-/commit/ee9bc9eca416
[14/14] drm/msm: drop the runtime PM flags from the KMS teardown
        https://gitlab.freedesktop.org/lumag/msm/-/commit/79ece3559874

Best regards,
-- 
With best wishes
Dmitry


