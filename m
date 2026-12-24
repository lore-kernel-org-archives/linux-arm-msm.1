Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121339;
	b=wV1lDV1/xBdx4gjUGxzS9NmejJ4Cy9mKR18LAhF4Wt2YWUvp7hrvtTX+nO6C2kHEO/6k
	 APk7+BpCHCkerLeALMB8vT5bviIPXI6N8K60vOZIdw/2U2Y5v+JP6GcomnI5RrG/Fgrte
	 TyOPuh1TmyMsaiVG7Xu2w7C02+aVM0UN84CwOemSzcW1fnAtO2+SgW/a68UGcudFvEyA5
	 99n0Mh00YYStZEfKucC+I8iBu7QYBd1yALmtHU/5Az9+mc947x08zmkASc7zAFTZuuZF6
	 amBRiPfNsXTQ7iFNr/Br6Crh40jcimQywAS88CHZ2fIidfRdmtL0FAMXmp2PRqpp1nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
	b=d76oNwsg4Lh90t+pSL8GmEyHuX9ezaULXp1ULA5+wXWxhQN9uZ74dmzWWD4uqCyuhFOS
	 yR09iMkjSkR0Kzpn7PblrTO2mdgG0pZey1gETDBPwhivgYCW+1LMLXqe+gtKgJU2xzoAh
	 4mbEGOGnECsDq7XKSbIG8ojkoIuEp7pZDNf+QjuSiK56yH9Yi0tfFHtygAwG1RTg0h9ZD
	 g7MSXKWW9lRXLD4mzlFgosDCCKe7rtFrOdqADU4PQKbNLIXTGBWT6obpYzSsRAsiKMc72
	 2dT//w41cLvXjggnaX3mePdtGx3SxiQ3ag9YVa937g1OWoEbwwTgSO9+eQPfL+kMe1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hMt6GmGQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXEsO2Lm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC57606A32A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC57606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hMt6GmGQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXEsO2Lm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3aNI1749385
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:08:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=X4Ld0eZkfGA4Mz4XcTQjqgKd
	9fPWsX5wk8ve1VkNVjI=; b=hMt6GmGQItjPGHf4zHG+kzPjjwIdj8nF7x9pb47x
	dGfHQgl7cDKli+ab05E4igXtbe5vyouVLcelGvzYkDHTWbuw+RLZ9Uof3hC/DVbE
	H5BjrpQUzWEGBEWWgipBw2rZCrm6jysVyWB7X2ALohTgFQnRR6KrQot7LC4f6Lu0
	U5yRWPoBjIJz0wbOB1QcZXw5pQw/FYlEYAIQ3lCas0lKd3BKCg7hFrTEwUGf8fDK
	mhlTIKp9tADSgq4vEwlSd4JqWlwjVsrOrEYTQ1EN77VViUr/5F49goSln1ayQv3X
	+07oTvf7+QfpGKyku5RMy3rHyAaCgkFPcYO4m+G+q6FywQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnkuvp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:08:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-952cd9b0194so572332985a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121337; x=1798726137; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
        b=QXEsO2Lms7OAdB/I+yL/kOYGZXVT1fjJzdHmIsOuxIWp1PHYr6hmlqARC7w41SuAd7
         HiRRUwV3Cw7WqLS2bsMCmU2KftSRcPasOQ93asMAu1i+y2MVDsNahyNrzKUfrOJHMyOk
         eN+Ou6372LcU0T1TxqNVME7e3CviEp1NShmYk7jVhbTqdN9rj9ZoepQeYu6ELCE6UJAL
         yy3JhNlAmhbMnZdueQwQtW5f6Df2tk+riQvrOOm4xhNufpa1akvE/yUc1003XD27e3i6
         G5hvnlfRsAY5PeVFYPOnxS0PHuhF5mwSCAYCcH3gBcJ+vkXZweU73Qevdpb6tzv4JNbH
         dAFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121337; x=1798726137;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X4Ld0eZkfGA4Mz4XcTQjqgKd9fPWsX5wk8ve1VkNVjI=;
        b=ERvgk6CjvCID//GcFNtsnwIP1BYKYK1Gc9EO+JG5DYosNYWgb8KdMmcnp/3KMF+fuB
         Kp9+1kPU5v1XshS5BPpV1ih/IuPBzgFCG8XQPvIC7Mu3e7V3mRVyVuxmqN2VffpH5dWg
         FLpXIv62CHKLYRHY4pUGG8EEUMXj72IavNM5pQ9X0Pdze8HjdiGMEkRBdp3EMnuOcOE4
         qbBa10j+AYjD1/lpL+bQc7FCNVTEzzXe1dw/VwCNtnyHx2+OQGkfm3m+wUYKgP+gcn6H
         PVlZrrFP3Fy1dGygGDM603joGbmH86IL7GDq9dWumW3Au0OEkJQssNFVAnIyVhjEKaML
         7vlg==
X-Forwarded-Encrypted: i=1; AL+hErEW0altDHBvUPSJ7LJPxRL2DCl2fXF4ePUHqY4ztEJQrd1e+gWsyz5w/8o3iJbrJUYLMR12SvdccUA2Fdfm@vger.kernel.org
X-Gm-Message-State: AB4q+uG///+sOMJBcsChONHU721evtmNMVGZDUHI/EXu2diwTboA9fkO
	9WzTwc1E1uGHva2xGTq04cS1J3iNJ8Xm7vSGDszALdjz+51z7QBjdDuMCAfd0U9X8QLvFmUv9U7
	HHNskP/XzsGIdPhzqPa93jwvOqps5FmOUfOZ3h1XjHx9EUqxqheSzN/wMKcUCgMKV0Qss
X-Gm-Gg: AZFdTZdSFM81cqFlsfzLRQtLJM4VkA4DZNMV2BsQYVCVhjcNqrVulXLJgeX8cNUYJsV
	D9eXJPC5p4IXCvmu4MUiYxVdxptwY3DA0JmqBXLqeIhXs4ghQT6yR0RaAcrKxPUiRSL/goqC9oP
	I5iug1mNQqAzcWSENwNzuSRNfXWYbzwEZ5IQm5HFEKyK3XmxDGtUaxbvpOXAS+gY1B/IrWJ1RP3
	pPk00ZpFYgAS5fdWlYydSUoHYPntBZkhyPEEJr6tY1vAEN9P+xKwhjxagpBstQQOYY+jqYGG8qh
	01kbrumu8lJ3WvhpeFIjGwTPRqqJHAhxRtXCS/C2Y4mEIYnLx3J+3t4ne8J6uGLOR0RgNA70bse
	EUGJxKkBABjgs4rJ0emPb9mtJ5qocgFZmtERbddHuJDvtJN1h4oGcDTZhQ3qyjDdoCYQAWXD2oK
	Fn
X-Received: by 2002:a05:620a:31a9:b0:953:72f6:2be0 with SMTP id af79cd13be357-9562c004425mr1592160485a.15.1798121336841;
        Thu, 24 Dec 2026 06:08:56 -0800 (PST)
X-Received: by 2002:a05:620a:31a9:b0:953:72f6:2be0 with SMTP id af79cd13be357-9562c004425mr1592149685a.15.1798121336218;
        Thu, 24 Dec 2026 06:08:56 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cceeb6sm35636948f8f.49.2026.12.24.06.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:08:55 -0800 (PST)
Date: Thu, 24 Dec 2026 16:08:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
 interconnect for adreno SMMU
Message-ID: <sqbeys24ikuyrpziukaag6yyhdybexdg6lravmm4i7kaewz2et@n5tgmmgdy3ta>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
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
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
X-Proofpoint-GUID: MzpHG1o-md5DCW7nyZMTVdnEuhkYrF9c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX6VZ01/82x0Co
 3gx/KhAjNjI37Uxqs6pJcT6IykJzUuwyh9ZCQYDT2+HcdL0si2Oc8jead0sDhl8G3pE+bPGI6UA
 mOQoEyDewf/+SJykZ23FC/qqB2DFs8ATxmK3E1RIGQKn5JLHaGIKtAs9ofhVYXlY/CsYdlJnKP7
 UebUD3WCUXg3ZW13BG6uLaJ0DguKjqZPC5ai2Zts7Y2yuKSlxt+TWBQd5N8u3Bgtt3rt+ckVvfe
 5xSySyaGN4YYk2spR18M1Eq1Vtye9FkLEFjEPc8lwadZMhthiK7plcrtzBl1/rbCty2BRQFyngz
 qfvcXYkNpQW4FFpV6QRjNAWO7Vwj56+E0aDxc6A5qd/D0H5KXl3hnZNmlNcBG4+NvCU4rqqJBSP
 lht2AX3ygGca5JJaJdkxkpsNnHz0CwnGohwEVx6da5bb0o6eh5QtwRngwD56MxEZi1UEZsgBrbe
 G4OPqoe9xxUXQbJDWJQ==
X-Proofpoint-ORIG-GUID: MzpHG1o-md5DCW7nyZMTVdnEuhkYrF9c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfXw80PafJFIbYP
 EaON1Vyxtkq1fohJZb3Sjkttnc5cSMp9RjwFfaZNE5KIIP8Q32IKpirl0nwcvnCD2fsUECR0LfU
 IsJ9bNYED2IMC1pKcJtajYchrDKya7s=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2d2779 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240056

On 26-12-01 21:01:51, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
