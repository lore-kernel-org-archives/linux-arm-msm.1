Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251947;
	b=AXRH12j8KT5/AvO+/9ZLe2BS0fCTzcBJij75Uz3Co0KwL6GlXE83fkgNRHQX/cgwZQRL
	 gENT48XnEF8PyKtMvEIiSPd8PKDAcMnKodqBw5y9ZQctT0E9OywCEW8t0xnU9FtnpbVM7
	 hfHqTPLrJavZtDVDC894r8tccCq/ww3lOdPcNFHFm0YQzLOIdUtisk7Mm1iMeoKM2i4tr
	 HB8iKy8cPWiEHyoQ8zGifsNsOpB77bhztdes9t/5DAB50ZHOaCXxHJOf/t1RQilzSKpy8
	 H5JMBlMR0CKEzUR9oNDRFZpl/jZZm60bUDtbEJ89W7aQ4N+giWFPs3NvDQlc8UiIwtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251947;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=;
	b=wxTLiY42dTSAYnauzAjQm5YWvNjfmcWbbV9Plrh+PYPbIiEfF99v2d+LUlRTFHoz3arF
	 JiFZ7Mx7EyrfcN0eivCl4Zfwe6/N9alEqsTOZLKerUXooE+SFKwNVFaMciZdlLScu55uP
	 MjvFtwMfOyQOZFZGRY6TBNRZ+8D3Lbg7UYKLH3iMEN7qvqF5anGGRMpsSRHd6aHboxwck
	 640TMzlVjmEaLlx018DseVImzUjtoHuYxVU/4ZrBbFkxTPyUc43w/79BX0f273UT7nTbw
	 13IXRsxgpz1YPn4jdOe6RylXi8SATyjq1CK5q5FkZlJoqLLoVQNGB4WA192bKwd72Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPji4AnO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MoKr2GDM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E52606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPji4AnO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MoKr2GDM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHE421079019
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:39:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=; b=oPji4AnO147mkVfm
	z2WqrZPCaGeKkvlcx21ZjX5rKBu0DVra/ieMtupKQc7eZqFv+hVe73Fy6S78s685
	zohwVjqOviRL+X52FNkYjccuIkpsgH3O2lzAlX4oJ2bpiPo5ZzlvPiGPuE0nt1GD
	Qa9qXapZjnI6aM0r9yw6eKvgRCD6DxQeQKO0HrJrm8IW+dMdJihJfTBKfeaZdkWI
	q/SUvkSkDojm3B51ko328A8R4ySD1zP1wpLeGH3ptWJFjknzOdxqr7mzUBH0kIVz
	6EVF8TcIAQs63EfxM7ugWfPhOn7VuSZgHblpn4QhiKKKRFDXLhp/HIQPPG4suwK0
	8FezfQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8graeg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:39:06 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-550b1b21674so7067301cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251945; x=1797856745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=;
        b=MoKr2GDMumfBiMPoPMfBqKQfnaDQfF/nJaFjsQxdKfq+JOFE+uuOkmuxmhpDGdgBaz
         sM619LHwUCvshd1dMU2w2jmK/dQIVPRLQNDBq+QWp3DMDE+N/jzS28bd/4jeTqZA30Nw
         SX9zFN7PNwjL8Yo3W8wAAzvCw/H5UFnS8lu1dilKl3+Mj925O6vpo4TA9jF3M4DzdXen
         3jVuDCFQmw4bVrWMzb6LH4uQU/HcxIzXLhHjcSx6FSuqTGvLsTSHKdVkBbkjAE8FM1MD
         FJsEtmg9c1IicRNAxyz54fqRT5NV1AtaijT61ACWriOAqHzorZ/KIO6cGBhXxyAQ+8A7
         CFHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251945; x=1797856745;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fpn9JcWjz+l+Efr5SAS6h7syKguw5bszNCcfLt5f/2g=;
        b=wxlE0GRFvdASXU5hJmOOFw4H1C75PUPQ7tfHhbRa7lAiS6NHislDbznOnPEY+lRLI0
         CTkmnG4nfAU4rprxiPnQIuMuCkCDbFz1MOc92pAUSJvfwSRU8w81513oLrjmrO691TKG
         THmZ+s4qHGSsMDLYEnAPSdRbwjCmv64Bihcohc+UwYPL3t3SBxr1gVUeWIWd5kF5I7C5
         M9r5zaqpdpEHwgzk+kNCSZpm3fjAF0sQ01HJitCyz3P5G/XePHrPHm9YuejkjfvEC1rU
         C5umZFpwRJpoxwa5qTnzHmOBQqYzM7nlIWEFMr73kpR403Epl8ROEbgUf2LL8maHwA89
         y7BQ==
X-Forwarded-Encrypted: i=1; AL+hErEqkonWPOefEOA1r0EPWPokFFOtqvPzfasagwBjWACOALrzgAR9D7NaCYdjOt4yQx/sxlhjfjzhXvyR710x@vger.kernel.org
X-Gm-Message-State: APuU4Z+wxQWeh1MjQff3DdmJh86cZs7a+xWDsXdqHcC30K2O1E93+iof
	eStwY5ztFfwO1hIuEJYpS4XJSan3c8sWGjM9ASC+WHX29301Ck1EQUdW25I9TOvgVU95BHTOuZj
	WFo+AYoXprmDbTP3wyAiQNwchvpF4MrKDHlkHmURYQH3x6XrGkWcqZGsTjJSuY95p/dw+
X-Gm-Gg: AZFdTZckfu65KPXFe5AwuYcSCIVFtUxC9b9f/fFCtf0mVKAMylLDhwe/JuPYvCpB2GP
	yluaOp6XFESrpgnff4ATuo343bP0xiiNniz99nCpRmYSfpqO75WhBdHqb5ym/p9YZfkdqfYp74v
	0F5LQJ33FFJWOJZAc7dsp1baLEjZDVa69r9rGBTQRXNAhmuVOTTx3uGdxVL1DMk49JgF+Kz5qIs
	JOCAAvmJ9eKUiYk9tJhgUHvR2Gyblok6+rxc0DTe7EOcjxdjZJt6UM6VhZ2dbgSiigOo/r81jJN
	NPay59v+CRMK7/L6FhwySSuNMgUeEJ9o8kLbvE8I4qtQfUtXhn5eDd2kSHe1C4S2UZ1jOwpQbHi
	JazrKIYycgOlGnWVhZ5xX+b2IQVextudRrIl9vuod88//ONDjqkmqOlqkVWrI76/+xyNYDdk=
X-Received: by 2002:a05:622a:8441:10b0:55e:af8b:e726 with SMTP id d75a77b69052e-55eaf8be976mr110004351cf.5.1797251945212;
        Mon, 14 Dec 2026 04:39:05 -0800 (PST)
X-Received: by 2002:a05:622a:8441:10b0:55e:af8b:e726 with SMTP id d75a77b69052e-55eaf8be976mr110003541cf.5.1797251944415;
        Mon, 14 Dec 2026 04:39:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0ff7sm1290522e87.52.2026.12.14.04.39.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:39:02 -0800 (PST)
Message-ID: <03b7a75b-1cbf-40e8-b382-027f892121b4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:38:59 +0100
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
Subject: Re: [PATCH v3 4/5] arm64: dts: qcom: maili: add iris video codec node
To: Wangao Wang <wangao.wang@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261119-add_iris_for_maili-v3-0-d47d047a3f7c@oss.qualcomm.com>
 <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261119-add_iris_for_maili-v3-4-d47d047a3f7c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX7NcrJE677lJA
 xcT2Pnpx4HnflTxixaBwQh7tIL5twaup1m6IigW2czB5mWnaWhhwjsTNO9CJ68xdcrfXpCBdAyK
 +ebvDN5vUlHWfjau0ejTu7wneu1fpZemT1iKAanjIHBbNHTEne5oPAZTcAiF7WquXra2bON27gl
 N+5i6oUrW/ik6l0JviRiBGA/f48ABkeT26bUL1163DLWBBh9q4egUAl8Ogkq2Mz4IaYCw3sn3ea
 SlDieP2duKbpTznzLHPcwMAFuzx/BFJKEab5rJm6jZy9zt7VcEZM6DgVeGU0oZkU6eyAV+KdDf1
 vc/a07Ghkhqt8S8aG7PXLBFvbqRehHcyB2/6Vb/UCLqMJzUpnh6u4Fib66mlStctq28rQOGqIU7
 rSxZnLK9WS8PTXdaKCWVaOvtJ7iJ6RUmfTdTBmr4QUxEs84lxyMkrdhKihNO6khOIJ/xwuQFSyF
 QYnJ/HLN4kB8CzUv4+A==
X-Proofpoint-GUID: EGawlH-VEGLNr7C_2zdSU06kk5fqTfGM
X-Proofpoint-ORIG-GUID: EGawlH-VEGLNr7C_2zdSU06kk5fqTfGM
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fe36a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=v_uuIaN51K7Rpv-7mJcA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX0N72p1NFwYD2
 XUGx95LPqXoSXkXx2qYG8RwivukkbBHHPiOGsYnmsaA7+x5j4sEwkqWjMSxqurOtGGUuIi1FCUG
 o0cI19M6XNlfFQkalrzI0xg/asiGrjw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 11/19/26 6:13 AM, Wangao Wang wrote:
> Add the iris video codec device node for the maili SoC, describing the
> register space, interrupt, five power domains, eight clocks, two
> interconnect paths for CPU config and video memory bandwidth, IOMMU
> Mappings, and the operating point table covering 240 MHz to 1000 MHz.
> 
> Signed-off-by: Wangao Wang <wangao.wang@oss.qualcomm.com>
> ---

Please resubmit this once the iommu/subnode blockers are out of
the way

Konrad
