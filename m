Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042641;
	b=qSaNH5s3pER3x0PqlJEDNABaOUM51+Z4VmGE8o3lY2KOZG6FKSRqv1Qw9fuK08PGW1tz
	 3J+MXVy+Y6eSk2+2e240VNdw4ytlYNr2hx+FiEAEl2chJmzDy+VavxLe7oJmXddq+IuVr
	 gJYtRFl+UFKtViWSe+nmDzesyzqP5kh9sz2WDWh1h3ga+cjpB/QlX4UE/9CDTXVIh1dF9
	 sHiEP71oF8dvZ3rkflrQDlkQJ8+BfEArzLV9WKSVmyHxd0ukvGhVpdYAka/t89+heKF3Y
	 mJMdUlyo8NcqEXZ+gXmo+6PrmFRKLYcroXB9csXLYDOLdVLOqqMPDN+pylQ29vaT/iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1UW5MA6VXTgVV/25Zo2jIOUE56HTF5d0ddK8cHG3T44=;
	b=O5c6/9bb3fAJvyNDEpvgGcWCQGFO3//wLPdgpfjCI+hfT5xX/J+zyvTm6/Q/OZRgXcZq
	 7H/87sQxOf/BqlYNyqBKXzWv1OE5PMYFkZuz6uDDocHpkVp0aAgoPTx0s2okX82jc8RAd
	 PmNS9GHCdWvAhxALAfMbXh89iaye1B+lHR0ZUBc+ga43FlE+mN8kEr2ekcH/ioKVmOu/V
	 WDY2B1+4560eBn2RuYiYlQoW7XVa9ukM8K4SaOplutHhrguPhKZDDWcQgFDaclQf06Lpx
	 LB6btMJnRdAQuG3Eu3GpbcP88gIV1kNrP+Hq5BlkW6gjILz2C316nMa24VqjBtr4pBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KoB4BsxI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ub9DQiOY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35749606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35749606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KoB4BsxI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ub9DQiOY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UmsW2283328
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:44:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1UW5MA6VXTgVV/25Zo2jIOUE56HTF5d0ddK8cHG3T44=; b=KoB4BsxIp8T6ybxM
	sObYD6YloI9eyofSl3pHOTERF6j9FbrNbGH55hBz9ilrX/hZrbSv4tAPn1P/eHSd
	Eyx+JCPzoWugo4035O3U/KUoBKwgXOBUTjTyTHp3XE7Z/919ZqLyuSLhyr9mZwjg
	YfjKefj5mVIa9eQCJWA5MWBZqhTgVNKBXzTB/n1kM6TKel/A5N0CikJ+/pp0xBb+
	PZoIoXKUX/3c+A3oXzaLXNkyPe3CUlA3NNQ5IcZYXGBjyUOR2xAgmkK7/wSNFBvb
	w7BdKP9Kl9Q2/ygTz+6YVZkvsnjuuLPwJizQ7Fw+59aKadTUXetRZ5E7XQTiA+Dv
	IcsF1Q==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95nds0wm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:44:00 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55b9c41fc3cso28926541cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042639; x=1796647439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1UW5MA6VXTgVV/25Zo2jIOUE56HTF5d0ddK8cHG3T44=;
        b=Ub9DQiOYEdxlc8qoz8IiAuutqAo2FWudC+Fn1bFYMGYM+z5/Fp6LGEP6DKCFNLO8mR
         FMSg/qJNYxc0Ez78Ovbk5JRPIwqD9aO3WWueLPk38Jc1N4GpL25S6Ij94a4ZVgqoCgnx
         y8FmrHGXBJsR3X4O4a7Ns+zpCy9B03UcoKJLGj5QoNHd5C7A2P2gSXH2c52pHtnU1YN4
         qhrGisT4EDRv37ZSN07+kv1BNFwhHcA1QM1vpSCJz04M/7hPso4yxJ+Bx/eb4xaGMTCn
         yN4Zscjdauuh89Avyy0/PDcxbrQVR/XmTlJeTWe2vU5qPqR7v2CveeudVN/TuPEov0YP
         aWJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042639; x=1796647439;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1UW5MA6VXTgVV/25Zo2jIOUE56HTF5d0ddK8cHG3T44=;
        b=jL7IEVt37KuH/UIZWN/H/L2CSYppldxkUEFEH3CcJMtzwmEgPZxcsFw7CWKUOtGxC4
         Ulvqsf0V9YWorHjwuGGsdjHsq/tV7km8P1unWvHJbZQjPDpl3zoHUvW3BHWyen2d5/dr
         Cl72QoJV5s9p5pPhs6MaF4cPAymRCXqZPHSd83HiV/sgu4noZKqiao+zqi+pvUzi3Rd8
         yl9iSTmnu+habtOK0k/S18ke/QemO3oIJ+01ts3RI90NiDAZXb2xsqLNjzE2FtHtXNJY
         gV53+KYT3SRLe8+Eww8l08uK9/MWPssTZRG26YJV50N3rlDrR1OBu7iKOkxThwWjBhHc
         Zcyw==
X-Forwarded-Encrypted: i=1; AL+hErHDjd7q6+mvsLxNkxzRkCggnpeI3CxWV8ZDLYeWbSnVrIINl61CCgQIFvjllA+or/EmVgC5n0TPUJm/pSyq@vger.kernel.org
X-Gm-Message-State: APuU4Z8jyu4oeh6Al3Je1eX2Xx85VJ5fYHo8xCcsGp2U4KJKk8ECYOLd
	TDLMTJlTPE1gjhVVVzE88BVFDo8Dx5L/w0SbU+h6TuiRHK0n2IsZTgmb1/oqK1tRXY5mCWfcJeO
	uo4Z743BUnmotS4LxTkZKlCC2ClKmdGe5TjetZiyn3rUiTF98pRhrOm8NS2z9KzF62ukf
X-Gm-Gg: AZFdTZfxgcK3nt9dwdwYRlJBtPF/6IRLBv0JchSq2KG8PEbEFOd1MIh2DuNhoUAauHN
	aH3noZJHpfOAFvMf7FPddmmZUW1jrHmXma5RQlxADK7SsCfgPodc5UDNlYPj9LMfriJHUmRQb9R
	OL5L6ucKobVgVAoeQQH7m5s9cfcmRuG2yeFOVcey/uVbHwe+0GN3xq7aoimpjIdvzuO1S7mTXtp
	GCQ1IigZW94QzmqCMGST2+1qPXBb1EeW5uEYlqwExIxjD0mjZG7afVtFhKNilQTXuZS0EGyEFtr
	MbVPbaLO1fbh2g4xnCHG44S3YoWMPeYnpMm7OsQhhuHXankU85wv8EctSB8r8XMQnmyBpHsqgol
	PJbloO6y1IASVLSpP7xxN0htV/JqNLw/nQID/ipoOMpcrrl9T0lB6Qw2MB+AswJawDhd6NsI=
X-Received: by 2002:ac8:409a:0:b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55dbbaaff03mr339929071cf.1.1796042639399;
        Mon, 30 Nov 2026 04:43:59 -0800 (PST)
X-Received: by 2002:ac8:409a:0:b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55dbbaaff03mr339928611cf.1.1796042638946;
        Mon, 30 Nov 2026 04:43:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8bd3sm8337798e87.27.2026.11.30.04.43.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:43:58 -0800 (PST)
Message-ID: <c3942d2a-9104-430d-80ae-b9ee865ad263@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:43:55 +0100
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
Subject: Re: [PATCH 2/2] i2c: qcom-cci: Do not disable the clocks twice on the
 probe error path
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
 <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d6f90 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=Tq-tU-NNrmZTVJd1:21 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vtxEUVkT7waMBiOsAPUA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: P1BofuYWhPJ8H6kP-oNCWxIx_6f7Ej63
X-Proofpoint-ORIG-GUID: P1BofuYWhPJ8H6kP-oNCWxIx_6f7Ej63
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX+iqqk+rcOroX
 /w3wZtWreOPxWCze26w/p/mN1CgAZyMk4Z3Mo3vXxNUjYM3qfffD0R1Ur9KDeaGn0erv+7+N1mY
 p6c7BRYuAzpxKE7VvTH9NIiRzPaQbyE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX3kQhxOqcwxbe
 qA1Byz+BF2ZT7vJ5s81IAXTM0R0IAfd+tAp7czpu8joa6nMjuEWnEhNCuc8a53hjMlCdAPH/2NZ
 es1o7d9lrxXYC65hPjZL+34vtSIYD4HBSZSmvX8z01ugs1mZgToc6GlE5vagnQjWARQCDXhMOOy
 JeVlAacR/2on6ZVar6HoXuGW1Ki6w06zuTBc7Wj01xWBxYkP9+JjcyXjEgOWi4sfLd6I4978qFE
 +Ygupt+nnZqofgqZ49McksPd7MeNQQbQUKWkgWXFO7HhBRZkSAAHm0ELINf6HEDsZZXWMvL27u0
 /uk7l/Rne5VDUkOBaB8pR9bTZ5JVDV86+ovumnAUPng+5TmzHetESjWn8frdAmcLkgqz6vS/FyA
 1B7vtPrT62qyME6fV3XDkxU54xpJlx0nfroS5PmNCN6JYwlU5Yw5xdwcc5lIVi64uLGEYOjvdEj
 qNcEmlwWYlP5QR1MMbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300050

On 11/30/26 1:32 PM, Loic Poulain wrote:
> From devm_pm_runtime_set_active_enabled() onwards the clocks are owned by
> runtime PM: the device is marked active while they are on, and the devres
> cleanup calls pm_runtime_dont_use_autosuspend(), which runtime suspends
> the device synchronously and so disables the clocks. The error_i2c path
> therefore has nothing left to undo, so return directly rather than
> falling through an unbalanced clk disabling.
> 
> Fixes: f98d49864821 ("i2c: qcom-cci: fix autosuspend cleanup")

gotta love fixing the fix! :D

> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
