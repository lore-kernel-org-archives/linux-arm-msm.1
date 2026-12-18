Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600310;
	b=YEf1J4eeyUxB98CJu94vnNxj5r67qCz9ORPunE4bCezl3ARNZ3uNJuUF5335voYmMQ6d
	 fNeR/YWr8riIR4gR3hJu5xHSLJqdr3/4HzqbOE3N3/0uVLf7XLVrpB7Nf88Lxl8QVKmGt
	 lY5cZrrfaCqn7Ux9pcY3skbtdkSx2S9qjb9cB9s3GyH/cEH4S+BRwFfgQGtHL7EMRe2EL
	 VmgTPWe9CELnTaQTIKEwWEaNVa9RBCt+qdgb5zTTJJ4VTeHdlh7mqZslis+HZE0gw16RV
	 /cAqioacdQC6XSr4UIDBQ8n8b4sCimNWEOy5+ToZwWqx06VtJMV24CG5IH+9gnUn7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
	b=N0BW2ROi9tvXi6GCqf8qkFn3Bi2pCF6fnrntfh50UY2ttL8qaKutj5DfL5sska1gBNcz
	 p8mlpaNgoWQS46ntxe6lj1B17A50TgFCTPyOzwiH21aF3v17Wbwkr67edL+pAlrnEPtmw
	 aeDaAYvxDTkTV1wZkV1Tg82sUvdOnOihq3ROkj3tNgQx0937veRPuuBSvZrfiQyzydSDb
	 /WHx2BTc+lq9kipCf8JNb7mABI4R1/qTuxaXDLmhmKnlkFzcNXFzEdYCiM9TmMcThcBZ/
	 fJAIgOB3DD9n+IvqMof+gKgfaBU3m2TnUiXysOiQGjJpijpD9Hs1PJHvf5iklZZFFRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVUvFPUu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPPjKe6R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E7E606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E7E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AVUvFPUu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPPjKe6R
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbMXc303875
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:25:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=; b=AVUvFPUuGUA4ZFU7
	M49xngMcD4A0XbqKnpPDfq+Fj2i6zuYOKHfBbUrdNQd308LJz7oL/zuWahYQG54V
	nMjMs/K7bN0TF1wChCdvZDjMh/2CRPR3fGsgS7ygBGxkm5hTNT41on3QBuB5V1PA
	6Okb6hIpX+sxi/STrnI2/WtntuH9aKc/svJtKWH9NtF87w/GS3YSVaKmJXsq5Whz
	T5KBJsdJ8OthYKXSUef0smysblkZFNryi1Ji7H/rh4pPzqhAtDfO06Jp3KPsqkP1
	z886luKz4poIr3XGMNg4Qiai03WO8ypZ+DrCZgzLJwzqaej0Y+qvClB2lov/beci
	D9ZSpw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e05uu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:25:08 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc2c798d76so39089137.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797600308; x=1798205108; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
        b=TPPjKe6Rg4tuX8G+B+lXtaOsdYcoTU1eVzT1yWR+AhOndNSPZOuv/VrVZq1g6dYsRj
         u67p78vdSyxPVXt+gtEEg/m3Wt3D9OCmiZWbjWNl2XM6km38hjPRMq1xSpi2XURHZsAe
         3PqDBiHNMw1Eko+kbjQo7LkAp+f3qXIMSSchsd7mYefNo4MEruen/nbh3nxaw/flthb5
         ciGJQJ6BnBe+sl7VE2I784+eLOav1nV5ldBABizk5OoBgbZonSdLITxQl8FdwHP5LJNM
         sFTApQi+bJRzm9AZS6AFktndSHv9KZgWZIia/gUiDp5uLg5aRpy/EX3AUPeqgto84bN7
         loFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600308; x=1798205108;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLKruGfSCkrILoZNxTzei2NMO9RrcTiEL19v7DGkWO4=;
        b=0ygOiRUJ5amUSgjwf5GIhO/cqTrZTmOm+lRDjgw13MpbHrWfiUX5iCyIM5q1PopJZN
         o4GYY1vMToX8fLJfR+uCPunFiQyZqZfvGXCOD2B9N5Q+mCNMlYkoHZYdsyc+So5qgNK7
         QeL3pnotPO+UReM0anbGvndmfZ1Uh5FeqkHSBFH19SbsEahsqCDi2WZZbfPf5piwDjBV
         MxDresam9Tn3cqcDUR1gLs+IGiYwFJkeif2BFnjO3BFfULkzcl6YVGx1ZLvwh8kAKTvt
         NV/JBjz56nQBu8jY3FKIyAUr/vWI3C5xV316p41N5wb0fKsPt23EAkWhBUxGhXFJrw3p
         MxDA==
X-Gm-Message-State: AB4q+uH+dWck/pfYgNuFrJPY36CSk/CvE3EbfDT6N/2vKi2Qyn5tTRcy
	bDwSOKF22siPUCFn/SnS8siOuq+3QHaCTWkMzqZ9+yf/w/SmW2OLOIJFwC6S4nUhWHt4Q5H5G3W
	Jrp52LoJxW3YRQ9VDWGobhk0BU6rPtnSULRLweY9mlojgix6rHE6nrUysvIqMh+N8TXLO
X-Gm-Gg: AZFdTZc9dK6MgK8q7qsQAQzLDMCGUQspge5w9Qa5vfLtZPEl1rT+2k2dqiTv8vuFdoj
	cI7ZwWIPfzfnXgl79XmwG/37o8cOqddDAujohPVFvZCDjWmnTSeZ/WqcZLGp1IgtkiAkDSf867M
	53Z8H2KS4BAbqHosYJtybA77DaSilV/+n9SzuHdyr78N6UC7AkUEONt2bzWdBA6hAO4GP/906Uf
	NPb2NaXVj6TPlneybs1o34IUJ+KxOaaBFFjRPNXNt2EJzqY68tv1XcrIeIvqlXMcnKjRLLOE03H
	CHMzf05i5wKUCtvsZa83o87EwE8ttGkfKG2OWj/GQBwO4lYIkmuz+k6c2RemLsGTtQo0QeU/R8h
	dg2efbGqK2rP+MtaLLUCtI9IwXJ7BAzDlgIku/GAX00rHFIYlKIivO1OIbSpNqAuvA1ARXFodxu
	inlRNuwA==
X-Received: by 2002:a67:eb5a:0:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd6bd400e7mr2809714137.0.1797600307790;
        Fri, 18 Dec 2026 05:25:07 -0800 (PST)
X-Received: by 2002:a67:eb5a:0:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd6bd400e7mr2809683137.0.1797600307334;
        Fri, 18 Dec 2026 05:25:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb55f0f2adsm1620486a12.32.2026.12.18.05.25.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:25:05 -0800 (PST)
Message-ID: <cc9e601e-8574-49b5-bd00-385dc5a77402@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:25:01 +0100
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: ipq5210: Add NSS clock
 controller node
To: Luo Jie <jie.luo@oss.qualcomm.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, netdev@vger.kernel.org,
        quic_kkumarcs@quicinc.com, quic_linchen@quicinc.com,
        quic_leiwei@quicinc.com
References: <20261116-qcom_ipq5210_nsscc-v3-0-1eaf92698379@oss.qualcomm.com>
 <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-qcom_ipq5210_nsscc-v3-4-1eaf92698379@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b253434 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=ZWAtO4WHPcvey9G0lJUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: ARIdPLxDnlSsNN6y6X3mUsLw73gXM-yp
X-Proofpoint-ORIG-GUID: ARIdPLxDnlSsNN6y6X3mUsLw73gXM-yp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfX5mZIznvJIL+Q
 ICqIfM1n7dt9nEfCvH9p2tcTMHbuVxdL80AiizmV2Wn4M9/cuVSgXS9Xmi9y/arqmU3CkYfXBhE
 JDyLVcp3Ut2jRXfM2CXExOjSyI8tiRKF3bb5HT3YmjeZeIBcIuH6K0MtwiSgaGOnrj+kQCUpfms
 tZr3lHm4NvCaQNWq9KSc2ig/O0YH7C340R9WP9L/ABBmzd9xIIAftG6l2n1B9gtEGvJFQwNvCQg
 K450fHbgR0jnD2XNHx2yPqNe/fogQumIqnKwBe2CoGAredb5t1WvvOEY8r/YYVbGxNGKmJ0Kauc
 XW/LbJ4iCJnuXkRKSpA9w96Z7sk/UJCXlbTTlIugFLcrj/sH2AcGvnszBf0INesNcOviVBFkAqn
 8EL3k3G/mnI7TxkKdC8Y/7VQrWyR1ZdCN3sEkW5PUI0xKIO8oGTt4XLZfdGAZQA5hP3h1ssCkZ3
 1R+DPKjJURRfD2I0IGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MyBTYWx0ZWRfXwZBoXE1giY2I
 Ic3ym1gZoWTJmnL8zoj2QCg/Svens5pEIQFRPmgayCwUGhgolfUrK2Pe/NXJ9e6v+Ar4jaR7727
 v6Bink1OPFajtG+t7RI+hkwTUi2DxYs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180053

On 11/16/26 11:19 AM, Luo Jie wrote:
> NSS clock controller provides the clocks and resets to the networking
> hardware blocks on the IPQ5210, such as PPE (Packet Process Engine) and
> the integrated EPHY.
> 
> Note that the CMN PLL output clock names are reversed with respect to the
> hardware block they actually feed: IPQ5210_PPE_CLK is wired to the NSS
> hardware block, and IPQ5210_NSS_CLK is wired to the PPE hardware block.
> Documentation is added in the DTS file to call this out and avoid
> confusion.

But is that a SoC-level confusion, i.e. are the internal connections
mislabeled, or is that just a mistake in the Linux driver?

Konrad
