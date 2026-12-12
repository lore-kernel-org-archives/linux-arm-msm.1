Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117514;
	b=naTT/0H8Md9Jkja+bjLZXsuqrOLRJvauPWwDv4oA8pD9f/o4T2KpbGd/IFSxpPBzFME9
	 CuryNddhrHOj8uh78VlkgnctCEYSXEC0VRlHeQJTb5baMwBWv5cEmmxuGLfj965+KF4aD
	 PLXc+LIKiC+c9kjE5qGGaXjxxOAf0CNPFhGHJwExG9P4Z5/bhqRKcJa4Si3gtwjTezhJ7
	 y3U0U0O2DjJTZ3ZIhya9PjBdz5egYszlc7DVBBXseJ/Qvc/IIC290lEyRyNsixu4PVhlk
	 yICvwg6TRoNzQKLKIh+sGO/Y+3g2vWvpuCFr+YAJHjIRY3cvWGuUb6sAR6urtuFn4ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=z95rTYalfNp6pc7AetkZhj2O437zv65PX+Mc+mQQCZ8=;
	b=5dvZAY2fKYgY/GJ9wvO0GAshf61X9FDCzz4rAE8gT+Bvy75bScBGlMrT9VV6YeBCgxm8
	 D1d6WewnKa2WVyJ4cTWrrc3w/BL8C7R8TA3OVAQm3infD26MJMdjbW+O3SSCs9vUK34wV
	 c+RGQbU72ZCknIEI0p+3LXfcV0AxLl9bIdznTsO7JrlsvtxTrPKB2ITpkvpRmZfmgmQnC
	 3OgDMl3Jc6knM2IS2IBYoZtcMZj48irnXQfQ8Qe3zB3KMoOjGfqSHL0Dpw5KUJoswJwOL
	 yTnsl8PbLathLRvSxs467L2nDZVzIuqtIT5zd4lt7aM9SlJTvh5hBo438E9kiWUQvxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oV55q+Jo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AT9iRHT7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8679606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8679606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oV55q+Jo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AT9iRHT7
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCLj2eD140470
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	z95rTYalfNp6pc7AetkZhj2O437zv65PX+Mc+mQQCZ8=; b=oV55q+JoAuiBAIqI
	eKHv7gj5f357sQV8FM3gokXc9HXKoXI4mk0aj5Y3oK0qGpjmjmuVCWJRmqeMXqGd
	D1HQGtlmuuuSk5itXj1/GNipFM5NqwDWrcOkoLlzts0QShFV+qtuvCG8SLgsD+qv
	xZPkrx7eeWzzn/rA9kfpQexZQnrheI31HzZQs5uF1wQbEfiHt07hCgQtkAoSlGVu
	JtIfi+yiS9hvRZH02nYhnSQKuU+csAHbqrSApD97duYY9r59LxLw186iFsl3Xp/F
	CmS//m/KU/uwqvMhhq2nRRvtf8F48kctSjRhMqMDkgpH/y3abAX8gANLEezaa76Y
	NrESQQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9kjw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:32 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d846fd50aso60744361cf.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117512; x=1797722312; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z95rTYalfNp6pc7AetkZhj2O437zv65PX+Mc+mQQCZ8=;
        b=AT9iRHT7fzmAIIdNaZUQ8OvOuAuusLgPPBryJEzOFK8BTS9ic7gBAoqL9HBTcMNQqV
         yoy4FynNRL2Hy16q59TY572N5u9MKJz+QABQosve/Tduh9c3NQ4MIoeHTrDqyhR6tA90
         E3jOPIiz3fqlT6EmNQp1RVQu/AC0qVuF/zJav3/xEnE6VkeR3r2TsoHVD+apcbWkGxIz
         TfkEz8gNWLCdw+fwLctB9jF4bLEGLaY7S5DN8mYEdLUHbNSCA8OzMHTmUXqcKz6HYuO0
         a2kagavY0Zi4JSQG7NNTf8yiZYsOHUANtwhx2M89uDoegfNp4HZwInRLIS6QBBmQtFpO
         E7uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117512; x=1797722312;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z95rTYalfNp6pc7AetkZhj2O437zv65PX+Mc+mQQCZ8=;
        b=D+QBAV9vfpMT7so3jJWcQ+LOGC+SVM9dkcFlnBLCDZMO+/ALmlcwor5Zycm964RIKT
         IJWEoZI7heZ53fsQYvPCaXLpvppAcbJS/j8ObyJgfvLuWlbN4unxto1x+wrbBTsrob8w
         f2YhVUtdpCCNXW/3V8C5g0xo86+rcmsOG6njr51O2QgFzj4ESFXFSq5RS//E7913jlAy
         vV6+87apjhhsMekhoecHzbwnnNkehWY8FvT5Hag/jFjrYSsieGMQKdai3aGUrACgoMmh
         O8m2OMr6CHmSzTXZCS3B/kwaEbF9ooLMawqW4xe6j4cX+JIy78VVEoC++tSuN7iCwEcj
         KDIQ==
X-Forwarded-Encrypted: i=1; AL+hErH1jZXMYG5R2lePqmmYhoB+FKJqxImKEEP+1TgulhA7ynCX6vWqV2zm1z/XD2YB/wQnKH0Hz2ubO0BvwblA@vger.kernel.org
X-Gm-Message-State: APuU4Z/ObUIGzfusiRDgySHB4TP4FH6DyyaF4WpqpSVPgszFx02+x51N
	UCB20nFmTBAr+fl6cmwHTqDlHdh8/UUN6WzyWrwRpVe/jFICs+mvG4SOoJRvZNm+f5rPyugrxPF
	QTtmrt1aqO0Crd07wjPQUaibjPMIxnYMTvCgPEfB1fULQccfceRMPdDmJXSaHfcDS1Bh2
X-Gm-Gg: AZFdTZe1QfosGrJ+BTPJCJ2L9CUR51QKDcOsi9gzsbhsmwg1UXnww2D7XfwIy/hm1EH
	2N9Dq7GiVMFhgCwUYmCmRRTzJhj9PYE10DDYBepMzEPPOSe2d0aQvB2TUyknEHHTkC3NjjtBbvb
	snWVdpVecSxUkYf0t5eTtA0SxRlUVlOpr9hUDPY4f+IQwrY5woaPxCKC6//96+gVLZb0hZ7uL0O
	sO8fjBTS7o++IAl01BkrvmWvuQ6kWHwKpPjjuD1KZffqP6LN+ZpfBQz88oq99ddgjj5j/Wf60vE
	k5ToVdhxdlTwSaocNxI7ScQ/xr+CnaFDu4weTqbDhCEN096iDoWyUBogs+jGOKc4XWqDDbcODEc
	IY/Du4+P2OK/SfVA5CN9Dh2GMXYk2HGA5XKyp+fy3Oo+klG8Zg/0YZYb15MVA9G2/mKl4kK9ZMy
	RIrYqLWs6tsZe5whaH225WYHrdhrTbVA0Y8rzjdV6HzbQdUr2/ju2tdmGa3rGDjw==
X-Received: by 2002:a05:622a:5a08:b0:536:702c:f8e0 with SMTP id d75a77b69052e-55ea9d9fademr44655281cf.49.1797117512326;
        Sat, 12 Dec 2026 15:18:32 -0800 (PST)
X-Received: by 2002:a05:622a:5a08:b0:536:702c:f8e0 with SMTP id d75a77b69052e-55ea9d9fademr44654951cf.49.1797117511898;
        Sat, 12 Dec 2026 15:18:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        robin.clark@oss.qualcomm.com, lumag@kernel.org,
        abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, liujianfeng1994@gmail.com
Subject: Re: [PATCH v3] drm/msm/dsi/phy: program PLL_SYSTEM_MUXES on the first PHY enable
Date: Sun, 13 Dec 2026 01:17:46 +0200
Message-ID: <179711279319.3092400.14944880881642175275.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126052049.1544229-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261126052049.1544229-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX2f9Ug81UhRh9
 vr905/quPgjLVSoFKZF3r+3l2wjQSHTRFdeBbfqF4aUv9cymMLBSpjAOkazkUCTryaZJHSfFHl/
 vntjgZdXjy8dTHuqk8S9wT537eszuPCZpyRNUZiLULNJIHs5fzyIl7sgd78weDMsGU0n2qM/+eB
 e/rsxVLOrvN47z6+wIeO3Y0aukPdsR4kZ9/sR5FAi5E8EjLCcbk/GZq12TTY+71ZgEuEvJWiXv2
 d3r1HSJipEZg3YIK5OVLEZexJIHjoBlhJXonSQnFALzRLATBPjWDyO1CDkaT3rlI4uEgOojTc3/
 LgtBqzlCvD/XcVlLddsnTXuGmOu7uM5Np5I53oaiRXBmAHY/hkHGGVuyqj8IFnGYGBSOCyq8YI8
 A47FXescl7O1dRls9tHGIT/GAhZ9GhcKy48ktI+nQPUCvP9dWcFeUsQaKUgGV1T4KKHPsAzsMho
 Hw3F2Cb68jWA5v0zwxQ==
X-Proofpoint-ORIG-GUID: BUaNGyM4GQxQDIpJmCXZ35XVN-AKkkF_
X-Proofpoint-GUID: BUaNGyM4GQxQDIpJmCXZ35XVN-AKkkF_
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dd648 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=e5mUnYsNAAAA:8
 a=Ao1EdGEoalTmsAYxDJ8A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/nAs6om0MbZ9
 7K9bG2iOqa4HXbDGYUQFs9jI3uyaLKUEJXsF+yvZ0nROethg4KJJ9f2hweqNfV0rXGzWTrQiZf5
 hFcl3Dzcc2fOe0hiYbmXDtP1jCKma5M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Thu, 26 Nov 2026 13:20:49 +0800, Qianhui Xu wrote:
> dsi_7nm_phy_enable() pre-seeds pll_enable_cnt to 1 while de-asserting
> DIGTOP_PWRDN_B and PLL_SHUTDOWNB, and dsi_pll_enable_pll_bias() returns
> early whenever the counter is already non-zero.  On the first PHY
> bring-up the bias helper therefore never reaches its
> PLL_SYSTEM_MUXES = 0xc0 write, and nothing else programs that register
> before the panel is powered up: PLL_SYSTEM_MUXES keeps 0x0, the locked
> PLL outputs are not routed to the lanes, and a panel wired for bonded
> DSI comes up with the backlight on and no image.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi/phy: program PLL_SYSTEM_MUXES on the first PHY enable
      https://gitlab.freedesktop.org/lumag/msm/-/commit/ad98aa1f1119

Best regards,
-- 
With best wishes
Dmitry


