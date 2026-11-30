Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032182;
	b=RzItd+D+TCDxaEsBrNbRWJyAlut814geLv4WmKsA/BKJV9t09d1xTlfPn/PNDolhrEU/
	 cN79OLKVw6fcwJoPHcShpd6GUfF5GzlLU2W+nz8QS+QDl2HhxNzJGxEMDgAfuMYIGl7KR
	 rPZY6MpZbFtkgHKun+oUvM/IPYtwyFbuCEBwjXOLGL2R3HnkJAz1UbAi7udVS/TVmAKz/
	 ticmvLRYAZ9hT1N7vPDSIM+qnre+a37p2JqtCE+U06XjD7BOgTtiQJ1ocRrWiDaOTKLxZ
	 PKf8NNdOvaOAMArxCZP/eO2/wk4xvYHrXxaspPx846jN5rMOnXMUqM4DgUD0butVQgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
	b=tnZpAdMVhtFJ1oS+TA/7wS11/kq4EHs3xyA+c5TiGmq1L+QKTjSAUQF1UxTOYIlPARfF
	 MOwlScuFpPmw4lljH4unbSpHmo7DlGqtpgi/tR2BNK2HnSuq+GERFzcXLvDjmZ/7VCZUH
	 2U6K0EEcVFM8HRafFAN92LtAT1c7AW/u7y6cHqH2iHb2ASyMh26KxNM3DDdFdAoXsz6TV
	 pFfOo3/QM4SDVkSdLz1oNHAWQ1i2MfV4DqeU+XosDzCCgi8yADtKlPjqaWuXeEWh4Q0TO
	 oSi6IK7qMB9s1dAoajEa0w/bKll6XcnWf3TuJ1+KxA6I0kjnBQeBpLpdFZLiP31dt0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BVg/rSQK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bo7g0uOa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314A1606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 314A1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVg/rSQK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bo7g0uOa
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrOK576004
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=; b=BVg/rSQKqeYiukEA
	CZrUZ5K24/88okoOedykaJzLRRQEd0x/aXUQuef+lEdyHIDlj0T819F8GV8EnhfN
	63aV1zIcmr5mcz8YoBqx+DTBiElnjd1r6e3h7o0SCykp2hGoir5A4+I5ERLbHp4s
	DVZpjjAuo+SydXuIAl2usCDcb6nPOBEAfFJ3TaEdlkDlqkvGNz+sYMz+W4ARR3ha
	a6mLbTJrIIY2wG5iFi/GRuS+sKfyqmmjLt1Kz/IqNQpeFjAYYWlvcszAPaVPAmcy
	ydZzpIpukHyo7f/iEWfjw7ax7c54KGaBt1sBRY07cIvTTzUrjEhwPB9vG3tDHaVA
	e+6TlA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgmgh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:49:41 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55cbd8c22b1so16788851cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032180; x=1796636980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
        b=Bo7g0uOateNLRkBdDdUwRwUs4BRYBnvIhCvmybWsBHyknXDs5RfHwXkBR28MSfOrVD
         y5T9NN3SfEVI/NGUUFkFuGIZt1jnwnwE0HMN+T6iTJj73+UIbqLPXbiPBvKRLAPcKDH/
         AmAER5xnQXadGdjp9pVmF8ZcxiIh8j2BvsXonF9YCARTZAv1FT9yJvqO/3Ym7aOUwpNh
         SgBqr55rzBdx43PHSVt5BA1uhQttbdJWTCrd7QhkOtsirb+gBl/u7Gdf7g7oDjN1KEnG
         yIPaqjvDN5LsmcTm8JTtmOEeqpKrW5t/cLATRhPgVGBp19MwNpFtp5PbbxB8cdI7Ljni
         GBVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032180; x=1796636980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
        b=DDP0mTCOrRjuW4gYisVq18f310e2/2DDhVxCLyeVyQjC8rnOfO4GZK/QP0o7+NlrPw
         eMTCnQXyzRBkRqhpjFNzZxlows8Kppu5pbK2uydfnXtOrh6+okIVSe4OSVGsl6QzRMZN
         Dkk0hBA165CY24tDq1WcB5KwP1xFSScxp6ezJhusMTH9IeqTe79FhPYMwwGvnB4f5sgU
         l+VltCK5SJJXU4T5p1ohvgpbE45poFF2V3mU6eCMDakhQSoDa8+aiAS3+3gyk0l07KmR
         KGFXk2QIYJVazdZGfMzvNBSyXat/in7Q9pCvNTSV6ssO2Vwf0TElixlm08KbZoOwPQjO
         zOtg==
X-Forwarded-Encrypted: i=1; AL+hErGBXUr9ae7vh1VKcFM9z7u9zmKxRIFfV9lyNmIZGY+MCdUDMjfYxCld+RIS85CQ3Dqys0mQqphLpc/ulIZn@vger.kernel.org
X-Gm-Message-State: APuU4Z+LtQFm4/T7G/v9UoMTZkEJlgIDPqSQYfoedGIXYgPrmH/GzlEn
	VijGtP0b0bRjs/gC1/InKCy5hH08AHJqbVj60FYLBOnauO9zgwSXb3CFmAu1+OyUTU6eskUvCH+
	qU94NUFmwnX4Ul3+q5JL3yB98j0qbKhKEqDU/3YpSRfKcSdsR0qEJ/U6uLkkxPRHowMtP
X-Gm-Gg: AZFdTZfMohWleDmZvsgaie/6YcqjIstpMzBwS4vPqC+tu4PjnKCEt0u14wwFGnI7CB5
	3yVkl31pKA6kKeN7pycKc1PshfWPqaGhRhiENrTEQYEXe0My+1YvbKNESR7R8L2+K9cOX61dpBu
	8cqOusPsgBL+nyDSQBk5UN7IqkFmUMoSbsRI8DnzhGhxZ+rdKr2h7iPBB4jVqUYhmwfeBaY2Atf
	tGvCuiUMDHrCHxC/nvV0FxCUk0b8aqgEYn66WwJ1I8fX3Jro06nIr11iXsevuRiDQZSdhtwFwyJ
	2/kDPN8e9bdh0TjaSwUuyXa3Q8KiB39l05GfYeOLRD1A4XU/V6my6SWLxR0Q26GFIwVEepXaHLK
	tSmeAzr/jyJIpi6dFSqPvcVNCfPKREST8NLJ6aOKtM//mYhlWFwruW2V322Xs4k30TFHqbN0=
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr564276431cf.2.1796032180448;
        Mon, 30 Nov 2026 01:49:40 -0800 (PST)
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr564276221cf.2.1796032180013;
        Mon, 30 Nov 2026 01:49:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:39 -0800 (PST)
Message-ID: <5964cde7-54ec-4782-961e-86388b6edefe@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:37 +0100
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
Subject: Re: [PATCH RESEND v4 08/20] arm64: dts: qcom: sm8250: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-8-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-8-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX7qT3q9QnF0lN
 MRPHc9QY5Is5Rs/DRWi2YrDEQf4+tiZ42Z6ff+jDS6I6H09znMDrLRjZnKupM4qRN1cTc6dX4ye
 QNgVermn8J8L64XoUg0rD14eE61aUarXB8dswloZNx3WLuh9cKy9pRlxV5y21p4KsN/jFdZc1N6
 ogHsnL39gLSNHy+ZQ7hgulZ9iLAJmhbJ1vo6NUolg+tRDXwGBwWloKCxNwHIfB9AkUPZ3IX5hm9
 +Rbt/QfbevbMvEmmTBAIcoIevPDfL8fH6+YkBerVF0wcB+OLCYhQUIlEkTks9wfV9pcYRcnO0Pq
 IEFfqVX29u8E7+CtD6ne1feuRVtfjMr5c4Yvf6Ltf4qjW9m+e7jZp8R8Ri26pmpjUZT5v5E3Dys
 B/S8J9Ly5USgGzpBY0aMF9xJypNGoKmnjdVV5v06uDfluI3GLY3jP45Lb4qAWSAokmQbBebvILX
 ZJQ0u5Qebr4xvrdTGQQ==
X-Proofpoint-ORIG-GUID: 8BSWAjIzEtxVNOkY34ArPl4baCw1o4ju
X-Proofpoint-GUID: 8BSWAjIzEtxVNOkY34ArPl4baCw1o4ju
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d46b5 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=hjoFGZ7mZGlOR1woDgQA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX9WiFDgfkcMqE
 2H1p+N6Pf2H4mt0c7M1WzWfMpqJZLI87ACY70jw8U4NypTsyjYk7KJU+ptoJ4xwi9gbogplqmG5
 HVDae48bH73glJao+FCKOQSclOK8dyA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8250 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
