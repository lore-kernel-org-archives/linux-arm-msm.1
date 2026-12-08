Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726495;
	b=sLdOYZ0kHymlHpIlr2CTEv3AiL8BvXkfSMnb/4Jz6NlvkFm8Mo/g3MEXh7F6cUaracJ8
	 UVPVbNosEQ0T4Axi8Z3ErQa8+jGNiphUvxNrLw4bH747/SXQsGR5U33jpQ1xrzj8T2YS2
	 I+aADabqyU1cPFP1CqEk6C+vNt/09gfhztpsdFydaGpeIBeNoUDRtoIj0n3nQA2f/5ZXm
	 1eSfyFA+PZkV4YexCtkuq+bWs0ams1tHqGVo5e+nGZTIXhSqzR/Q3+/V/bFRKsy7VlUPZ
	 c/7v3Ygzgh3WtIScU+2Pl21daDD5H8rk+lKTHTCE7PxoHyQW+bR9jOCfKliNKs07eaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8MqrmgAHLfVK7thm3JD3mpkr+zb/Lz6SPJDk4xbORNg=;
	b=DMHmCExHt3OG9AIRKMC5QCPlSUG+thARDUYXQmZvwfMvtdMb+O5iOZL6+oO1kSOYT7zo
	 XL1/JIkCtPPsc+l4t6XQhvBlVqeDlEHpyEGF2EwXIZCbTL+sv2ISs6FOcRdD86LXrCqDY
	 NGUPd+M0PT7NLAMD5LpX1gYmjHYOL+32kOA/AINuN/m24mJvqMuxnfCkpMTZtSUZfRD+K
	 JsuVMWgsk1NqlaWDsPz+kf9jztnc7GCTITZCD3O95ZomIdRO74jrhhNYTH2rcK/szsgAB
	 o2VZgpS0yMOzBujH3y8F3uThOPowlR+kDxBod6TB8fnY6X93LhGw4wf7gNDkA1APtoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YWHdkCYq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T1kvFnRP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53449606A33B
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53449606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YWHdkCYq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T1kvFnRP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88Ginc136121
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:41:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8MqrmgAHLfVK7thm3JD3mpkr
	+zb/Lz6SPJDk4xbORNg=; b=YWHdkCYqgGyZiG68qiRcuJ4sFJZhkCo5Dvx3e0qA
	loXuI7/cBWSx3vPYv2Jk3uFVFvXPCjUpObsRIAk+k81ugrhau5h+9Ph0+lTyK0Fa
	EDvyfHJjzPEDoTB04C8j6Er75o+SLae9Y5LAnU6QANif8QhNGS2ZRH9BbAhDH2dR
	9Xqu5lgKo3H9NsYwEt+KAkmFxin6UJYn48LBeeuUNAlWNYbHuqubBr2nNFigr/J5
	qP/EPVFDndyImMRfmijI8Syd0/9twA6lU+zuHKwdGSJMd8PxzdXIiPkApJKOOVS6
	zQfe3n2yZFKhAk2IB9Sifq+u8RspDLj11FSqVCHTwRjQyg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890gmb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:41:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9493e89d4f9so602501585a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726494; x=1797331294; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8MqrmgAHLfVK7thm3JD3mpkr+zb/Lz6SPJDk4xbORNg=;
        b=T1kvFnRP/X2379vgppP44lXY2BBAoIOseKlINE4en+UtXAWvL9Vuf8ElFnB3UHTT1N
         UdFYeRG+7ZB5Bvbh0Ar1k45/tvZiXV9I/KJ//L3bdzUlqlXkijMdWlgl657N2MpYIRIp
         M5ewTfhnu+mdgMuoDB3Ekofh+O4cTDZxCIfc0hFc0Ti+g3tvCXsinqUjpGsJ6Nju7VFV
         kqZrF3J7Xpfa88OKs5DL4xQN5lh5eE7ppFC9MUxW9iYAlHymMFPQwIgJgLJDPT140awO
         SaFF3faN2jZehiNCtj/L0r/8FhW2f0K2HL8jAYqzteOwrMFf+TuCHP2neltoQcbbJzCx
         v+Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726494; x=1797331294;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8MqrmgAHLfVK7thm3JD3mpkr+zb/Lz6SPJDk4xbORNg=;
        b=nYD804izhYNPF2OOs2uOZyYwLqE1QuoJ1yybdVOupnwt0ZxjhAQ6iENcWiD+iyDcOV
         o7duMoyXp0k90EfguzNUuBTUQjUPnZnvohPUAkYPXqGTyDZ2UcbciT+aTGxnz5OngF9S
         U6J6KbgMWoM1t3xPZQcEAZ4MwLHhwK4kOC77+gl4v+8jgl4MwfA0hBsKtnOBb+d1OWRD
         PPUrJv5aAmjm9P7i5fcXfc8mjC/LB7gryOnWlMbn/M8g558R1ghDN5BVyL22ytiG6GD+
         p491yRiYVwzI+CVbZSX7dnm/4KThhJnSTrXEjDnRmtH/FX7eYj0SADbAKZ8a1JY6XxX7
         C7rg==
X-Forwarded-Encrypted: i=1; AL+hErGNrDT3751jiGFer7ycRnaQuc2X4J9lcMTCiBCgD8yvXQS2GxbL5tnuGFKtbzlr2K3IPWEYiqKXzP1B46cK@vger.kernel.org
X-Gm-Message-State: APuU4Z+yU60SW6yDkeFQvHdVVB/N+mBTO/DCKndkaI9neSGT6WnPIfGx
	Iv6wgfDbcI8NxSdVdmO3yFkCYM3ihoZP7NwtnbtrP17DLb51cQ7XPt+PXki3uM8dqph2qXT3UPC
	XaaKQybUuz/97pce5AWZvcsdLowdT8cIgvirVej305rkG+Rt3BR9zR/OKTPLV+Y7hbkGB
X-Gm-Gg: AZFdTZcvo6W709AEiaDhz5rGQY/Hs1D3ETqIO80s/qPgzvdmbDpSgzFXpJauB+QfrjR
	PAvXYobCUPqix0qGSor8YGq+PaosJA9VA0rLFIjo0fmkEJ/u9awyG23y8zLayfX5NWXaQP8CkbD
	1dyXZ5h1tcHdlf/hhR2Y35cXIpJfBDtoZdJVcj03XO4HJ3zfjVAv32FTnt8R8eew1TDlQ/zlOn6
	F+0dwHSSvMDrLykAydPPO8ZuwAa6rlFEL6FAedLIij5FY7X/9RSuejaYuYENUnse3chyGzVlADT
	4AeCc+PqpE+f+9oRZLr9D5dMRsOc1wea17AjTQ2GBq6IlBcYB6iv6fReoyuHMUxzeAz2i1wb7Q1
	VNUlUuOW6BXSp7tsL8zV4KJpigZ7k6a65Jy+Zq9WykareIVS1galfFbu8skd5
X-Received: by 2002:a05:620a:5404:10b0:949:727a:44e8 with SMTP id af79cd13be357-94ab27a718cmr335775185a.35.1796726493490;
        Tue, 08 Dec 2026 02:41:33 -0800 (PST)
X-Received: by 2002:a05:620a:5404:10b0:949:727a:44e8 with SMTP id af79cd13be357-94ab27a718cmr335773785a.35.1796726492867;
        Tue, 08 Dec 2026 02:41:32 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a19d7sm36514615e9.0.2026.12.08.02.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:41:32 -0800 (PST)
Date: Tue, 8 Dec 2026 12:41:30 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sm8650-valve-deckard: add Type-C
 connector
Message-ID: <xrhiwpyp3s4lpcpbi3zskrbqydryf7jba6nlkdwbv4majious3@rblvpzbdl5ok>
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-3-4af33e89ea9e@linaro.org>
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
In-Reply-To: <20261125-topic-sm8650-deckard-tcpm-v1-3-4af33e89ea9e@linaro.org>
X-Proofpoint-GUID: 7HYKXNzkIZYLsjrerq-s97YiZAa6xIFC
X-Proofpoint-ORIG-GUID: 7HYKXNzkIZYLsjrerq-s97YiZAa6xIFC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX6Bm+ysdIzrqp
 oACv66VDahycO6nPt5YNd6h++j4/ZA5tht/sWikXX1E0jHcgQMB0roJz3ptz6jvL1tCaJRJkCbt
 Bw0/+pfH4j88aLBUC1Bra6G0z7doWKdzPaaD5ITOxYu+aXEcLY8tOAQeWEVu7Ljg4c9yXNyTY62
 D3V8dcW5lIJBfaeugtOFr/VxI82H1qvW3q15qjMvCrBc0Jwc/11FLRwjzNyeKFWwDuX9iRaV+Ha
 5lG/YA4jlLJZr5MB3/B4YlUZiNeNnbRCiAd4gs65yOeMEsJERrg1aIR0kD+dB/DYGtWRmKqEl8k
 UcndmdFda5st6UwlywiA5z/j4a4/qBJdP4nDiteLQQ+zm3AU8NzYmOA/Cn+GLm9+yQJz8XAK/z2
 kihyMNPqe0lTp/AEsztchxzNn09D7KOLHB0WEwkUIg/zZyXZQu7GHqV4a8vTxlYDVb/eQHFSsBO
 Ao0hFLvMtoHaVM9LcTg==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17dede cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=EjUQKXRHW6SIlQkBmAYA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX1z/Oqm1DxWUx
 Vyq8EV7fa+J/tSTN6hnmB+aV/IzqtkAtI319UPuRAGnFlrtcuqQ5TLKWkQ5npVTG+W0UpzAXiYc
 ORPACoVqwrTKww3tNBwXeuKFj2D5/j4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080035

On 26-11-25 12:54:08, Neil Armstrong wrote:
> Enable the Type-C controller and PHY on the PM8550b and add a
> connector tied to the USB3 controller to support dual data-role
> and power-mode.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
