Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427310;
	b=c4kntzNCZgEE2dkBfPglE4XhpKlHkvSjReGqrBbCzKorbvnivmBjNVob12toPpkSvnRY
	 o5KUoWBqWWDMjSLXS744NV9LWhIaPlv924nlS6ZB2kmmSSdUu2sTQJU07yb02v/Vsxt07
	 dZTCjGpxYap6zabO2uLMDiTilbbqY6pKfM4VoJxFPLcmO2mtGDoK5E0vNTQd8sYTrnWu8
	 //7KSEOfznRLBObyyvvX5vD6QTr4t9TIk9C6UGwHZk3z8QT6s4hG3XtA6AYEhsKRRh09B
	 +DD5l5QOYmLhVcVV2e2dp+VEEKA1GGefi9LR/l+FdE6EkMHKDnjpk4KwZ0Trf5oj8nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yA5oxQD1sppHjxNY4/gEzFgcszqIKvzAfXEMURkbFaU=;
	b=Dz6wZatwbc8ghnSrJeZc9fI7eGxHOg8BknVifQ9FwV+R9DUP1vbYn4XX0Tkk7dYsO1qF
	 T/cC+Y8++CB5V2ajwH96Z7DSzJ++aNNf2qjIV9XKG7O5b5zsEcz4bmtTphQTiESlKFMPM
	 X4UpWW8iJtkyTNdcJBayl7s6PZBnNJKwkhXkKt538TnC+xA12EF4OYbOcYMzuCdRnGGZX
	 XN+FTf2Fki4PHqLw0clDkYo72UUIp89lf3q/uvDp9cEk4nwElqEvOJ9be/VnfrcatsGjK
	 C6XXDilXVr8YrOCW9IqFqMggixBDb9kfna9jjSz2IZbq1xcg774938v0mB3c3x9HNLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILO9Pnj4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YOG1ExCl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45668606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45668606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILO9Pnj4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YOG1ExCl
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbF9M3909887
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:21:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yA5oxQD1sppHjxNY4/gEzFgcszqIKvzAfXEMURkbFaU=; b=ILO9Pnj4wJzWJVHY
	fW94XHS48ohucfucw2iOFTYTcDJxgFE2GWJOmyR6iQ5CyQeK7mi3frbJTh8tceHL
	XibLp3/Jei9ejZzoFKLb6vqevlkMGSrD+lKBJVXNmy+8HOilm7kCnhnBh1dKIs4u
	7Uw7vrPIU7Jx5KpCx2+nqFMvkGsmT6uZWGab2ecgyQPiUKdMZT+mvd/wCXyLb1oF
	0ECr8zKVyu6+ZIhDAXWIZ4QRN5Ogwq4Qq2zf0yxEDExkCOx2xQmOwJg5huXvEtF3
	5sCFwNA0ktsVxwrpDLXp4Tlufvqbfls71Bwvr5LFmGLkhzS3PNIQ+M/WmRjkgcjL
	cZUfOQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2vvj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:21:48 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db02f5350aso36638137.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427307; x=1798032107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yA5oxQD1sppHjxNY4/gEzFgcszqIKvzAfXEMURkbFaU=;
        b=YOG1ExCljqiPtXDPQoJum4MVNBPIh7GyItS5k5ehe4YtP72U0NrSLGaLsdQvdJ06pb
         IOtBsBQfeHF9JQN9zFcIJLrjZxikI6ajVfaYUufvEMDRyLmI9ShN/WXyBGnrhku1Czqm
         TdPoO+knmcgJpTr04eqPPCHkkwt9/ZlEE28c9pFtATMZZqSqpsNy/Ad+1dOxs2JFTFFo
         ROtyh0rMVRuXyRgDZ1XUBAm3m69eoP55MPPgHhZXGjrjP28IZymCjXQfLjvqj/Vd4+bK
         vJ7st+epmYl4QY/86o5Z9WlG/vdA7g5I8ZKb8omx20KHuIdjvyBLYe+e8yTyr0pUNsJG
         p2mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427307; x=1798032107;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yA5oxQD1sppHjxNY4/gEzFgcszqIKvzAfXEMURkbFaU=;
        b=vml9E/BKDS/ec8AymYlYARRxdac5OsIVRofDGQcZS3qbVXnJOhFmNWrji7pRC8TWSm
         yU4nJeMgpmwCZEllmvJ30VWrSJz30222ISojBl3fBQ9pkRi08NJscSVl14XmiTWCb63c
         Vb0+59LrrijL+KqHFcrqQjQGEdbHF4HhcYmFQTtzfLxRv0E7aieqG6nN5RyR8lJ5En9O
         iancO9bAmV7DJKu1EM+O47rWLn4gzbfsI/dpl9dOZsC9dvHBmpBa/07oLyKKtMGRYRj4
         NuIShGRFcrnDR9iPJ54fNBHGcxCUjHRfNtDb/tq8sXj6vkyqhmc/scsowxp5K16USDnC
         Z/Kg==
X-Forwarded-Encrypted: i=1; AL+hErG+/XbNtuuFDSzD6UQ02s+1t/IMqQdf1qVM2ZPDjOFFPSeMulVhcBO2owYU9ElVLjW34gqragTTYJivsG59@vger.kernel.org
X-Gm-Message-State: AB4q+uH8i1a7tmNpfR3+eYN691KuFpYYLFqZuDvvhJePRyEcoaqUWYol
	iXIypE4HDJBpHk7LeysnZNyf3HqIEJ1erdDzdsqjPzwyXzo8d+QIB4+GeL8qkk7ObNQdO3dFRoA
	ruxMolLysKul2opgRsbzWx7rwDuOOeogWM9GcLg03tiworivKnaMg5XjiBA8n9puc9WkP
X-Gm-Gg: AZFdTZc8oiM4+pudE9HymWFSjsye9UzaGjs90BQff/IDwdH/X8ofgT1N+3QDM6js6W4
	wUpNWozsBKV9iK8IzS8xlpJ4dDfOdhXCMMtaavV78yZK6XmfsEJ2yx+g2rCSNeskfzrQSl8fsGK
	mFS+haeeAFsPGDcCPX0QvDef6BoSy3GpRe+krzO402KUy04DxY216DN2WC2/UzWSMcI1Furs6kB
	1k0Me5o2fZtFa98PHx3X45ACbIovvaVpF8n4S3QTrvG4A0dyug8+T3W/YvrYwxjsn06LYvEKgh+
	jqAXOf3bZtRVU9BAk+kTNH68Wq4EAHAYJl331aPn8T5vAf/KliaJxryS6/JvDUEIWEvgNrC2FXc
	NaAqDO2bV3j0J5FtGI3CEH1FfRLX/c151UTwXWG9550TgEy7JE1bSD2nuwfSgTJBISBK8cOS6Xn
	BsAD9w8w==
X-Received: by 2002:a05:6122:8185:b0:5f0:390e:6a50 with SMTP id 71dfb90a1353d-5f1ab3ff648mr1493104e0c.2.1797427307312;
        Wed, 16 Dec 2026 05:21:47 -0800 (PST)
X-Received: by 2002:a05:6122:8185:b0:5f0:390e:6a50 with SMTP id 71dfb90a1353d-5f1ab3ff648mr1493075e0c.2.1797427306755;
        Wed, 16 Dec 2026 05:21:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf446sm77876566b.60.2026.12.16.05.21.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:21:45 -0800 (PST)
Message-ID: <492a3eb9-caf2-4769-85fb-47b192eb68f1@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:21:43 +0100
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
Subject: Re: [PATCH v3 03/11] drm/msm/dp: keep training pattern active until
 stream video is ready
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
        Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
 <20261202234640.9379-4-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202234640.9379-4-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: c4SaT03oKvTE98g8yBAwzn6rcRfXLvdo
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b22906c cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gxl3bz0cAAAA:8 a=pGLkceISAAAA:8 a=wgcyqc9aviVXaAF__poA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-ORIG-GUID: c4SaT03oKvTE98g8yBAwzn6rcRfXLvdo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX+A18cKVbpeN5
 8lpcEd7A7ikkILNzldtM8delaoHZSLzBHS1Kp0hELdR64Lpwr9HfE9U/Hk4RP1TuQgOBxTtVjQ6
 psSvlxiYutjybJOm5RqNnlu+5fcyx2A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX2xipuiRTuTAd
 tgIryAuc9HtLm+9WVrUzcdBQhqZcRAECI+ifKOPtDhcsqrUNXG9en90rBY3ZUMbf+1VFdC4y+Li
 8yc9864BAp95VBjVZIN37Oep5Qwmz8DAAazD2xGtjIdB8H2t6W0IPwx6qAwXhLG9Id3D7gMwchK
 hsNurRpux3+4Sn/oPcuYNTAek4n104QIs3UVl0MVXa1b0dFdVOl6AjjLMSKj2KhG9tQqN+OCIci
 xUVNb1Q7EaUqcW0k5rrhfPLBSjuRcBpxZickjAnoCZI/sKZF4OhvVHsFcLlrilwUIv6mZ0aXKOM
 mFI/wmYjgFhWm4Whb+oEsUCtX6/xe4XTYZ7Sy7Afo3RbaLwJx7ZltEesarNlmyrBiXWteAMcz4B
 xxQGhZYk7uZTTuj++t20D6o7YCG2q26iUgw80TjqMU445LcG/xjS4tzfJQFx45K9Z6LAUCNJdzp
 72TQQpNJ+cV8aJQSeFA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053

On 12/3/26 12:46 AM, Gianfranco Mariotti wrote:
> Commit ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two
> parts") introduced two regressions on DisplayPort re-plug:
> 
> 1. msm_dp_display_prepare_link() called msm_dp_ctrl_on_link() on every
>    prepare (even when power_on was already true) and unconditionally set
>    force_link_train = true when !power_on, causing
>    msm_dp_ctrl_prepare_stream_on() to immediately re-run link training a
>    second time right after msm_dp_ctrl_on_link() succeeded. Only call
>    msm_dp_ctrl_on_link() when !power_on, and pass force_link_train =
>    false to msm_dp_ctrl_prepare_stream_on() so it only retrains if
>    channel equalization was lost.
> 
> 2. Splitting msm_dp_ctrl_on_stream() left
>    msm_dp_ctrl_clear_training_pattern() in
>    msm_dp_ctrl_prepare_stream_on(), clearing DP_TRAINING_PATTERN_SET
>    (DPCD 0x102 = 0x00, which re-enables the sink descrambler) ~45 ms
>    before msm_dp_ctrl_on_stream() enables the pixel clock, programs the
>    TU, and switches REG_DP_STATE_CTRL to DP_STATE_CTRL_SEND_VIDEO.
>    During that window the DPTX remains in MR_LINK_TRAINING2 transmitting
>    unscrambled TPS symbols, causing SST monitors to lose symbol lock.
> 
> Move msm_dp_ctrl_clear_training_pattern() back into
> msm_dp_ctrl_on_stream() immediately before DP_STATE_CTRL_SEND_VIDEO.
> 
> Fixes: ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two parts")
> Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---

The code has changed a bit since, please rebase

Konrad
