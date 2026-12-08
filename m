Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728220;
	b=OTjspgnXX/Euts2d11wf3spXo6RwZq0LMWz3wHI6E/mHTClsGCxltRBuiXbUp/P+SYsu
	 Ygtt3FFKLGXpUKh/lZ03A33F/F1Qsa+X4u1Jdbagqq6uaOjYtT7slMCen6bbxAY/cmyzj
	 r/R/RwVLnWfnsBibMfVeMrkt+PN2qn8UlYbLIp+B/skDtOz4DsAkFlwYH7yxh4/xSUjZc
	 M0xjjJYJkHICEYHGqGyhZkyUR4y3J3+MwKjvofzaHCSkH5XgWtCU+qZ8nH4kkg1gYWpa6
	 ryGvlYSVuFWjEvqrr9ig1pKGXbfoaR2yks1XNr2hDffLGyo1q05zznvbZm+3RxteH6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728220;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kE0L/v9ZxNg/KZf5vhbfrlqOJO7Ct8AzQDuII7CZx7s=;
	b=3edFsGK744OEgMSnF0ClGFwx7xdXWDz/BOTPIJ+1LwNdcZrLTxWYObMKMegSI7buoa/B
	 DwDfThfi5hHLxpEDzyedAGLq4Tn57yKL7KWFkKYksmpLEC/cF5Jvj0datItOw49wXq0uX
	 enKT/N7gFxfWzOvQYr5BdZubIZtGNpLTZiL1H7lBECZw0Mv0VyRuwGBa/g0BmZWdjafVt
	 xAFz4W/VWmwAUuN8wK0qLSwqQatny+SA6z+oZaVq3unM68znY1f3FnINb/rhLXDDRIGLF
	 QHGDPp2FVj1JSMTVNpHJVDSQ99BxDKgP2roeT3YDw96LrsAav2kDJeCJKM1UXiRVgVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HeQSC+nv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDIca6Tq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D996606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D996606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HeQSC+nv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDIca6Tq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G19S226115
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:10:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kE0L/v9ZxNg/KZf5vhbfrlqO
	JO7Ct8AzQDuII7CZx7s=; b=HeQSC+nvgiBbJnvUJpy1gHrbSWFc1AZVUu3tQcSo
	oWlr6zC6BCo+7i9L07tptxz2kKKi7QFrGo+nk6Ju1CEX4bL+1vPSnLVf9djFNSI7
	cNFVLLn6AB4t3oCAR+H7bP2QJ5oXNKJ/kXlc6hbgXKSrf46xIz7s5eBYUAiGrBgC
	R4fbRfxmMNXj7HSbiqVH3TRTcIn2bpPYcbtApcLXQ7Boy4fiIrC+6txFwPWWwrwW
	0XZoC+Tn2U4V6orgZY3JrYtPpMBUW8wFtgtLSUz7R14NCqtNt6DyJshNuFmTH2qC
	2DpH2uApfOkdEuvkDjx24/FAHr2g06dnHlzbJXiV8t/6Qw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygkah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:10:18 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639e1so729950885a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728218; x=1797333018; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kE0L/v9ZxNg/KZf5vhbfrlqOJO7Ct8AzQDuII7CZx7s=;
        b=PDIca6Tqsg4u7QbJIu51Fsvc5okkaFPuNbj49fDRzrRefJTvZ5r98iwf58Qpg+ax5y
         UrwCc8NS0YaLAOtQE/UiEgltHS3/W5io3+vpT4QScTC3V7322DCYzRd9TGiqBKvrsUIX
         C3XbnN83oFDZngOys9lZ5XGIzQgc4NBNliTBCEwjxI0Y5RSthV6dZ80h1rE9WsDfiV4P
         6TEhnyyTYCVcM9GTehd6Sb3KBvHhpmq9kUPjuhEY7kUkojpvhRGhAkpGcE+2WlZu7Y51
         fQCv0R2F5HLR2uDVoMBWW40AcdVacN01hTu/cxSoFYqYAG7WZvsuCqiQIiDV5WzS5Q2i
         3g+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728218; x=1797333018;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kE0L/v9ZxNg/KZf5vhbfrlqOJO7Ct8AzQDuII7CZx7s=;
        b=XriF6baoJO5TQT8bUv0B246WHt2nugGzdjdthQOwESeUn2q9IbO0IY67JfZhNMZjeV
         Pdunz8PfKgkv14ZEyvwMgNXzRxY9XnWuTigYxwItb3YXlvwFVlvC9FYocPZCKBOIOUE6
         oiwO8eVxN0GkgKoU+Hq5QC14oFM7RU14eN9Ab8vb3r9l9Z9WSdNf2z+tKEA5eDKZNKnM
         NjN4PEKweYvZLx8H3LdcAwf1iAAENWjOFsEG5KC3c8bYjsqWDAXBzW10U5yAmyh3kkwu
         gtBtE2Tn+qkj5kLXm+rbkg2bHc1BYiSsl7fBX5afL5EFThxWxalDsGDvuXO4N/xSHbbw
         DJGA==
X-Forwarded-Encrypted: i=1; AL+hErGvHzuADCaa36fLEVLUcEcC2W+33t+ckCdBuNwrHuDJ5KoicES22csL3b/QIxWonVTOFt+DepWkBwzHRKoP@vger.kernel.org
X-Gm-Message-State: APuU4Z+vDLOujtQL9izN9uCAz8CxdxGIQoPpIAkvyRBSmB/2ye/ZOfGW
	o7/9xsWCZKrk8nHbL52wiQPacOaqoyWOEO0cGNxRf+btybl1iAYPG1L/U66Hvw27f6bhUFp8jgn
	23+TrQugQr7N1eJ+r+LuC3jFhADuckdwd7z8Y+bQcupqNN73gXwMFrhnrB46kim0cymig
X-Gm-Gg: AZFdTZe7/FTRL/H+yNDe918jCb07h3z6rEP7MKQgiy5oVqnNjjOW04+i7OsqigEJ+b6
	XGXtR3R7J6lzYOAL2JNg9g6i7YrZYuHLGIKeOUirv2NA25aGROEq6T4zy3+uclKSbTDskMmyGVi
	nqDhRDoKCTJKB6CVj6NAOZquoWkMNem6QlfzMe2WAPM/7JP3s9pBxVbD4N9FiuuE2TPeBe2+Acp
	yxb3CZjkDgCLSFC57WQQ6jTjId0uJwMu0gl9nPX4VG2pywhDvg2hivdkz1fJVBJBTBj/A2wzTGf
	Ths9dgyzOQz8jIVxzfI5ujjGN8GCf1Wjy8w8DqzuXe8sTvp01QdbRIrqSDgbSHmzst9F9rckC8b
	BLJP/nvpY3kYxmAU4U0TTLv68Sq51EnJY8uWg4ns3C3stgOJIGsYJd7hRRHon
X-Received: by 2002:a05:620a:8002:b0:94a:7b5d:a285 with SMTP id af79cd13be357-94a82f2a518mr1866760685a.75.1796728217468;
        Tue, 08 Dec 2026 03:10:17 -0800 (PST)
X-Received: by 2002:a05:620a:8002:b0:94a:7b5d:a285 with SMTP id af79cd13be357-94a82f2a518mr1866755485a.75.1796728216838;
        Tue, 08 Dec 2026 03:10:16 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf39a0sm76976625e9.1.2026.12.08.03.10.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:10:16 -0800 (PST)
Date: Tue, 8 Dec 2026 13:10:14 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/4] arm64: dts: qcom: sm8750: Add CoreSight nodes for
 APSS debug block
Message-ID: <fpbsc5bunureqrmaf7ykovokvmtkdfliuaeru5mxoycqzjub4p@fyimjiswdnxp>
References: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
 <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-2-4e3f42b072e4@oss.qualcomm.com>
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
In-Reply-To: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-2-4e3f42b072e4@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX3/Aw45EenuF4
 0ywPkzpihkCsRrzMWTujD293BDhdYU4hDguYXA9V84aIcRbRPfmBkFy0K2a/do05xRydFecmGB8
 4VgKzj8jzQxceuBE00PpxaVLyqwikF2KF9LoHjJKWurvxqr0BqbtLQ5LsDqdiV+NaS5atR4UT74
 iVIClntNXqALF5OWN9fks+tUdZMoI+n7IWddTHL4vuinm9Zn2/CTadlc/zwzz3W8orl6aQ3j8CH
 HnBI/4z+VfjdyzGeR4hmWhR8FJ5kgLSa0yjhk+hWf26Ocjqb5oJP0vwvWcCyG+t65r6VOY5YsVK
 l+EiMXA8OUd3AEynMVdElyiYePwhPai5QJ30EpDf3qWyq2FAcSSplzyZROyYLnWIohkgZsmnhpn
 iSF5Namsco6VXUc6bVLpXszqd2YAeMsXVEWTwNETpmBMTHhK9XdYUeeUhgo7f1sC/lNoq6oHvzM
 4L7jozZq8Nn838QYJjQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXzPuKKA2jEHbm
 rJK7zZJvZ3TBdcF1BuF9vfvjTfMRyCoyCB8MGgUFep6UZ6n4S0vuhbkc0V3Bf3jXcnXaneC8RBb
 sjKwRzolVpSX411UPqzDVsXM/8SusF8=
X-Proofpoint-GUID: MM6QktK6VSBCjLP19heOlNGwjiQLraJQ
X-Proofpoint-ORIG-GUID: MM6QktK6VSBCjLP19heOlNGwjiQLraJQ
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e59a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Y4ElfvY1W1FPfAZC0MEA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 17:57:04, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETM,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to enable
> ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated always-on
> rail. Add a power-domains property referencing the corresponding
> cluster0_pd/cluster1_pd domain to each of these nodes, so their power
> state is tied to the CPU cluster domain and the runtime PM core can
> power the domain on before the devices are accessed and let it be
> powered off otherwise.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Since you sent this new version while I was reviewing v3, I'll replicate
here my R-b tags.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
