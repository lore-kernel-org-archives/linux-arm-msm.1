Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117509;
	b=t48lYTN4bK+Pn4D30GTL08RNxVc5HZQoo4sY0FtUhQRzkiImiGOh0n0ghcVMtNM/Fp61
	 cNAW3hCQxkfbubFl5FSzqb3v9ud9ZSXc2wnP02LBWXOKGEGFTgbcEm3VJrqxeZWkfP/le
	 YQUaei6bmECFhSOvXqWDDBe6iHrxCF3PzUQa8IpWHJZ1E4upWezc/mKy+VQVJhBqkkCfB
	 GdMcyWP/oWdqQze5X/skRp0rq+S885toq32Xq2lG3E0hs80xPdOFpvgPoqZnQiH76Fyfo
	 6xOYIdqzD7Vh5mLXKxSVgNv9E3e57f56bZxTQ5Oj2cnOgWUGN/gjTleLu0FnwTeXpbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pOzLnoCZnPAMhkyv/YSeaDUZpK8L3ZKC05erjiXx26w=;
	b=PSBUyGnYKqBvkTpsFSKIM+/MFLN+AemDQtRk868LtzW8MFNaU7mwjZc2BgwCVi6C/heZ
	 ZvxUOrxX1hzuXhJu7A5kTLH7rLpawbY+Ya+IoBAO9XJJsHgSnOhFe4iqYc4yPqlXBvmou
	 s8HiJzZu5ZxSP9lpDE4Sqq/wN+v6A5XTgdFXAK5xlsj8Q/DiwjhVJRcL0y3+HIFb6X7bJ
	 hq93eoxLb1Y0g/Wab0jDRPy4XNoGPW7ENhv3sSNCB9nxEgXA9RGc9SNjn42clGDrdxTu3
	 rZhq1M0FsV7dBjVCs0KjCWxQC/JsIUps6YcqH9lQCMaI3mBiL2chVS8zXKwRxH+0lFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kd4itvAs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fl99d4sB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE9E606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kd4itvAs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fl99d4sB
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbDlh3697429
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pOzLnoCZnPAMhkyv/YSeaDUZpK8L3ZKC05erjiXx26w=; b=Kd4itvAsXOXwQV0O
	TYLE2VO1cRpvPoug85wALvY0YiQF61rlr1yJAdL6h3JrhS4a53aIzd7sEIH7RyW8
	I3lwXijdaGbFI7rL+ZBGsvx1evk465CSpp8KpdPPz+PqT8DDB1OQ9sj1Eo4uJhRD
	XvFdQ16MkN8CwmPmH1N5kx5GxqiUgiqLk0Wnn74gKTybySmtIzT6aT1tA9M8uN+8
	B3nFeUNnvtd1+PKtKgghEPz5qfuNTHtm5Mp/pwleVp0v0XeM7fVUY93QE2qj5fxV
	0KyUL7e0h/aFUqdVAUlR7OPhWGkLe3tp1q7eTXI+NH/IL7Gp9BzWKrP+1bhcGIiF
	cr45Zg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt9nrh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:28 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c5cbc838aso58123171cf.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117508; x=1797722308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pOzLnoCZnPAMhkyv/YSeaDUZpK8L3ZKC05erjiXx26w=;
        b=Fl99d4sBvyh5VEzj6acJINkecQWT6/U0jJrwYJ4UveDPbhIxWKR1cDahpUyqDUDk+R
         m3yEAQ2Zox3udlNM0VXghRTU9v5cmwJv2hPyjk2r8bWbKUX1NKRWbRQtpxbOGzC+ZZhd
         djWTtcOOgr92J3Qd/13ztZo9BOtG5qcFQPbtjtMOV7VojtFmHrSK+k5ehX2KCpSSe89T
         QD43+mnjBv5v6TnNezgQvEUGIB8nyWhLBxn2pnWxSgzaPHuOsoJtckp2MSYRGKxEShPb
         6kViAA3YwcaTw9pJXZYnJqRrmoGtmSf2Fr0ofxFADsmOGaUB0TRweV4gJoChm+VuRpP9
         hYSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117508; x=1797722308;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pOzLnoCZnPAMhkyv/YSeaDUZpK8L3ZKC05erjiXx26w=;
        b=Rt8jDdPbSoZ/BXxJ+ISemrJbfaz+FL3ZejNOBJn8EjT76ElD3ck+BtO0D7jj4f9KKy
         0pqnvKzFwExEb2n7WE3pjcqYJi3SUpAHYHFv2aTIX4hbBqtoOjtMqDaVch7QnHTJFJZu
         CSzaa2QNDwCOQ/Ag5ZlA/ObYPzOVZ5gHfPxRfCvobij7g5C6UUlQ42rttkNFyWDLt1TW
         8sbNTThyBCnzUNbioJUqjUW2UvBZS6yfe79kcQGiOWnoGrsn70uXUH06VmoZLHnrl1A5
         oL5fnKZvupSUnXwhQKUloRlt1iaNMSJ2Uf+epFasjEem+wsmJFB8kCexwgFORe1m039B
         Tt/A==
X-Forwarded-Encrypted: i=1; AL+hErFATZ3TqxxH50+SNKKgYz7KiZysskSZe+GPcjcdhHG/SiRYes2XxNQ1/ZU452nYQiYN+LXVuqNXkQPDuOk/@vger.kernel.org
X-Gm-Message-State: APuU4Z8Q+uuug/pgtIsMQ/J9j4H89cP8iP5yjiGDGaww56TTHDw5zF9r
	4aEAWRheJg67W1TfwSTbgA4qQn4qeTAqwuYmpMC+SyQDJt+ySqSaLGNYDfJ0fcNO6fruUHTVLRl
	bECLh0UFOUm2gyRdFsDu7sqrw4+NiRmpYKA/VxEeOg837kEVOC0J2gQcwPTy5Hvt27Ls2
X-Gm-Gg: AZFdTZdy1/pqhRKtenLEsQAx5zo31vyDQNBADW+yHLUG+Pq6cQalqsrFlqR2hCPCAoP
	oxWKElGfWyNBOErx/18k9a13XN0CDN3voRHYCPKzYaF4MepEGkM6Xr4DVbhELgI/1n3dop6/5/b
	nUlKbomiw3thGjnCCTxwn3Hy8FHDeHzVpw9mG+FIxXE8yjX5vEpjM/43o+Sguzw0LM/tpH00B51
	bG4HGeenRToOB3/cbQqB2ack6bFOP6Xne5Ec2GBxQm1PIwtcgFYrSSu8enC6jtkTztyJ22aE37O
	o00xVeTeIq0RKApjJv41BmucgXpPFRuzskCSjmaBEp9AVgouxoSKS71/SpYrNkYVh04Hn90Sl+4
	EFvsdK114MOI3hpwz4IjNyf/0TwcpxYFkrERypss896l9tsf16ldWcGwVmz1pJ28RMrdOyt4JqY
	2W36ilrQRJS1o110/086wO/L2f2yA2w7bXlJzZRf497Bv6ZXGtTwJShCJPmi1SUg==
X-Received: by 2002:a05:622a:1b90:b0:55c:5ebd:8823 with SMTP id d75a77b69052e-55eab5e2834mr43443181cf.66.1797117507668;
        Sat, 12 Dec 2026 15:18:27 -0800 (PST)
X-Received: by 2002:a05:622a:1b90:b0:55c:5ebd:8823 with SMTP id d75a77b69052e-55eab5e2834mr43442761cf.66.1797117507236;
        Sat, 12 Dec 2026 15:18:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Vladimir Zapolskiy <vz@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Pengyu Luo <mitltlatltl@gmail.com>,
        Alexander Koskovich <akoskovich@pm.me>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Kavan Smith <kavansmith82@gmail.com>,
        Jonathan Marek <jonathan@marek.ca>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm/dsi: Fix TX buffer pin leak on command transfers
Date: Sun, 13 Dec 2026 01:17:44 +0200
Message-ID: <179711279318.3092400.13306622679619902920.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126141942.335280-1-vz@kernel.org>
References: <20261126141942.335280-1-vz@kernel.org>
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
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1dd644 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=e5mUnYsNAAAA:8
 a=ecfqNK7sj-ePWU8nbCEA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=kacYvNCVWA4VmyqE58fU:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX7IeRvb1Wh8SE
 wJOrcFaM2ApYFNXIhdTu8i+IXiT/GKh7nJQLO67lhp95744KJQyz2eOmqCzsAC88YdBkgEI1rV5
 b0cfM1TMspZtrEiZjcx8VyZT9E1kCNaXKn3MtZHpmGJCwkUhXEYNDgHC/2gbaq9N9AS9xiBByOz
 FjdKqX+rTRypt7kOA5SJbFzzNAGN1I9bgFjV1ehdyuYZBvBGmt0nZC1jf+PmDCNy0oc3vCtSMDw
 AStz85VwEfjyEo60Jl1wqWJVEAQbuCNX9ednMXPZl6Y5ywI/Ts8U1Erdou/MblKsARb8WU5UNVp
 4vxucFjKXnQecY6KwmuyDEcojhOy/ZRBoE5/NRTAbPxOiL5Rt4aaRCgZ9rprrPvyAY0pRQob0VV
 sdC3d7Pi7APQZZDypiurk1A9gNt+PHQWoNKlWkKuh4CeNaRBUx3pnWMU4rkal4qUMWHhPdJ2xNd
 vsMbU1MmIuIgLxyGQoQ==
X-Proofpoint-ORIG-GUID: 2LGUMaVsVuKLAmfPgE2hRWbus_WsyviN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3Xm7XNUrAtps
 Mffhym6LFcva3+Qy5ODfbVwlEN2ljyhoOf8+MqQTNI2S9aOKWET6w8BnpbClDekW4fW1ni5EsoP
 t+2bE04cgngPucyWtAGIlvd9LiCbcaI=
X-Proofpoint-GUID: 2LGUMaVsVuKLAmfPgE2hRWbus_WsyviN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Thu, 26 Nov 2026 16:19:42 +0200, Vladimir Zapolskiy wrote:
> The DSI 6G TX buffer is allocated by msm_gem_kernel_new(), which pins
> the buffer object in the KMS address space and returns its IOVA, but the
> returned IOVA is ignored. Instead dsi_dma_base_get_6g() calls
> msm_gem_get_and_pin_iova() on every DSI command transfer to get the TX
> buffer address, and the buffer is never unpinned after the transfer.
> 
> As a result the pin count of the TX buffer object grows with every
> transmitted DSI command, and when the buffer is freed by
> msm_gem_kernel_put(), which drops only the pin taken on allocation,
> the object is freed while still pinned:
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi: Fix TX buffer pin leak on command transfers
      https://gitlab.freedesktop.org/lumag/msm/-/commit/7026f9d39493

Best regards,
-- 
With best wishes
Dmitry


