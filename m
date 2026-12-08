Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725016;
	b=evi31r9BJ1s2z2lFMCuYPTSvREXiW0m+76SrzITiU17zQpyoIiImpwPTq3VhYiXsfLD9
	 R+WAMMFoyB4ohNuOBwttYfrUOdZEMLpibS/cjT8PZzb0TVwTA9Cacd9QkS+s+sDLYOfcI
	 t1j6TWwASWR2jRcwGroGl+UPftGmsMUEyK8OfYm/yrTPTSbCzKbpil7tl7AF/5wJu2x6k
	 +pV2jBAY7BcKgj66a1N21wo/xeSolzcK7cFR+0XskWJ122Ur8tv9qkPMunXpg7XYS8ssv
	 of14aWpzyXMFQMaz7FSkShAHTa+CPxOQkb7M89RokEJhd2gj+Euyx659UFnrXIngzdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SuFuSl0G9jBAgtUow6evrGZK6pS62cSQWUBQq+99YPI=;
	b=D+sXxpAAEWRljjE1DIgLxvAatJhNAAlOUBhpXUIzvEZFoUxJYw6K/MJ8Ii9Sp3Rz/8Vd
	 ou4mEtSr01vikkMt3PWmWNMtL1ZGyVy9UMpLRSQwf/zhBFLurjuwMzuGGB7nKll4ZfqWd
	 xCEsfmB0K+wN201C1FGGR205c+OZ4FrZEGke7OHhvBKECL69mX8lUGlTcKYxnAi1CPW2s
	 XmPD59MQmREz+tmP2ms9at2/3VPoDv8e7+LBZLqS1neHtadW8cBnDKS5fYqurWQWUMV6j
	 tQu9Mdk1DSL7kkV2vwEtkwPpDDYi/V83iksvS9dqLwueBaWpVAbesJUTegc92hYacKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AE6ktQ6v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hB6chqIb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E092606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E092606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AE6ktQ6v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hB6chqIb
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88GcCc135896
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:16:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SuFuSl0G9jBAgtUow6evrGZK
	6pS62cSQWUBQq+99YPI=; b=AE6ktQ6vFx6Q6fNOlzeoEO2ERw4763QzAYC1js58
	HOUEomBvgdNin5eliw2+MKTNPp9QYgPSNrdB5YAMi2bbOYh7EThaxVmC/nXdAJVr
	ydhp2j5K1Sjn+rR8DcDS4cit+bvmCBNtAd4zWXlmH15wjZG4P43tc+u+dWQuOHej
	YCC9X6ZV/xsgBXw3HrdYFs20DVil9TU4jqKT8NrdATzKYHCYc+4163XzaBMImJCL
	zpl83YsO3Uvh+aeSMzYqbViCXKjtvz21Ih4v0pRNkB9ok7cmEK8xFPqaWWEaAKdi
	n0y6STN3r69tHBBONVkzE9bARs9WJKg1x8dsvs8UAOpGoA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890e8f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:16:54 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9806756ea40so3453453241.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725014; x=1797329814; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SuFuSl0G9jBAgtUow6evrGZK6pS62cSQWUBQq+99YPI=;
        b=hB6chqIbHOdj0o8+igo+uspoRJFMqkjySpTJh3ZlRnDrFdcNCyU2KAcpjQCNgZaY1F
         7LOfkd1e5HBeoRrevCeWcICjXJI9ZS8v0iEJhdEH0NELVC7jtspKvFjcR9uHAMGhfLyX
         oVqN2OyFzZRBwd+fFX7Ibw3+185QwtE5mLDSniVMOmm6zOL4mv+a+HzNrgttYpwdealT
         afDi3mpJorHsp72zyx9Zr/eDsxQ6qfY4UmN70amEvV58wMrz3zP1fh/t/AVPzqLUNum+
         +ZnOwdpn2CVecUCb2ga0TW5M4MrYid33hQIq54S96WoY8vRrE1fF8zKBorNiBON+E+l6
         MH9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725014; x=1797329814;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SuFuSl0G9jBAgtUow6evrGZK6pS62cSQWUBQq+99YPI=;
        b=EGITkTK/+dLJbBgn43e7XUuQbZVDebs/65uz1PhpEQ2K9A+44X8qPAS0BYPyWGbwb9
         bel6ACJfzTnzMSBWOMatB7+S9gJvyhE4j+UqcA34NaV+nTWlxMdfbCY6AGd7ioKCIYbm
         toAuei6aOgKiTZC0nkZmFH4NYgypKTS1nob2Ej9kWhONdW77uX5nLRT7GcZ6KoTqUPIo
         x8tgAaFBYaOVTkF5gfLjDaoYg/n8tlrPHG4eKKJWHDW8u4PmuOE3SXUiLSuGtLELsT5w
         LGSRUIoD0MVpdi6sX2nEhBvpkS7sICSHD2txpAHO6dDw3nNdA3EBAwld2JNWaWtP5sw8
         LRaQ==
X-Forwarded-Encrypted: i=1; AL+hErHPao/w7izODVs8nIj9yy9gcg/SA9VxMl4tzPwe8XHBhUFzHnTc8qcsS8kqnIP7+WIJ/0bmnQmQYEtixUio@vger.kernel.org
X-Gm-Message-State: AB4q+uFCD8yo1k5RFhs/1p5lfo4F29+b6rooqH0syU+D16e2V98Zjzs4
	w3U3dKb/+REQsXfV0Iik44auUkaUnNUga/Bjnfvma++p74dHb+JOeIM1zqGvW/pPT+pUMxXXBxC
	i2WgXRLLjlva0Eoq0q4Hqkg1HxNgfi9/wNbSSvbvn85sBwul8PbHql4vedD2y0Jcz64b3
X-Gm-Gg: AZFdTZeEnYwSDXsPlF0NO6kpJFaETaFM3iY6CePSblaE3EwrvUMdeKKW8o4wMlNBb3A
	8z9suWrRdcHXQ2K3B+rQw8O38WJa/tzdUypt9m/H7crflkOGg15jbdpu3EoZfi9hmyy8gdVIvby
	mnT1hikoKqC+g2f8mrE32PHr9WAZm5ih8f1XqEy9bS10LNI82EiYk0YzCdMYXxF1qpx68sGTr5H
	+kmnXpB8WZK6/CnHEH1d5l0cujoH0k7f4HfW59XDPxIfBoWsDj9GWf3xsrLxS0sqjxyIZp8vieZ
	rtSET6deuVu97JG8LIr56VJNS5ZLSVr3ufv8IlbcbLHQRDWDks6n563GLwhvEh1KXj1LXtHjz/t
	CIblvdOhoRi5gb1+dbU6Pic5XL+B9fe5Zl/VGuQGs9NXUXdBK9QeZAB9loGUt9w==
X-Received: by 2002:a05:6102:1490:b0:7db:21f1:67c7 with SMTP id ada2fe7eead31-7db21f17201mr4335097137.36.1796725013728;
        Tue, 08 Dec 2026 02:16:53 -0800 (PST)
X-Received: by 2002:a05:6102:1490:b0:7db:21f1:67c7 with SMTP id ada2fe7eead31-7db21f17201mr4335081137.36.1796725013167;
        Tue, 08 Dec 2026 02:16:53 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dd8da3e9cfsm5257638f8f.32.2026.12.08.02.16.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:16:52 -0800 (PST)
Date: Tue, 8 Dec 2026 12:16:51 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>,
        Burke Cates <burke.cates@gmail.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 1/2] phy: qcom: edp: split power-on sequencing by PHY
 version
Message-ID: <mpytbv376ichulqx7u2ujqy7nd36yfg4yub2hikwfduaw6c52h@7xzgt7st4gcm>
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
 <20261207-glymur-edp-phy-v2-1-8248f71f56d2@oss.qualcomm.com>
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
In-Reply-To: <20261207-glymur-edp-phy-v2-1-8248f71f56d2@oss.qualcomm.com>
X-Proofpoint-GUID: vNSSR-8lSzmrNj5ywREmW4LdWtH1IPly
X-Proofpoint-ORIG-GUID: vNSSR-8lSzmrNj5ywREmW4LdWtH1IPly
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfX6b3kAOkCvjMz
 tjuwjPRr8LosTrLFXLPLZu2ta2P2g6oUbY5GrWs7a8wORIs9un+e6x7WbAiP5CbzuvCnqyBw1D9
 5P21zVL99hxMqGZqj7u7QUG7mleL+CMgBa9crUNdU4nZcgWiE/h9ikTh+CIIqrx6Wz8k2ntoQgD
 Ft25teF55dJa+8kHlwRTwGfZX9/pOGUXRvMoKlgzgB4Zer1EpsiGPQXGKjZBLdE36C2pToSMyfT
 GzV0Raax22LsaHB8MHlnEGzdU/2oYdtsH0mZ27fCAhONBBmtWR6IEh8vp+q1cBy0ZDfXBOVASs4
 Ec6TaFFO2i3vYjbX7ZQ9z74iWIoEWGtffWXq0399N1yb2UN2IihqRdwu92NOVac8qUAOwdSS8nG
 fwMl9TL1n/bxbKKeBVsecCoMEJNuGhzVbhFbv3IheiLISa5heQWu9CSKJx5R2QxAXIp6zT1mFCb
 CNaiXqkr3RP4tQTePsQ==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17d916 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=9J-gdWK_GAKDd1IsY10A:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfX+GZpp0w+oGFj
 piEf12moK3qr6YjyW7ZoQLTMm/XZisTrooN7hsc5G8iuOEiz5PvmxZg/qQnCV8J8cEE3GWxFSdT
 iaAA4GoLIZdoj8WjURB+MBloMYHB9J4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080033

On 26-12-07 13:57:26, Bjorn Andersson wrote:
> The eDP PHY power-on sequence has grown version-specific differences,
> but qcom_edp_phy_power_on() still contains the sequence as one shared
> flow. This makes it difficult to add newer PHY programming without
> interleaving it with the v4/v6 sequence.
> 
> Split the power-on sequence into version callbacks for the parts that
> differ between PHY revisions:
> 
>   - pre-power-on preparation
>   - TX programming before PLL enable
>   - rate/PCS programming
>   - lane programming after PLL enable
>   - final status polling
> 
> Keep the existing v4/v6 sequence as the v46 implementation, and wire v8
> to the same callbacks for now. This keeps the programming unchanged
> while making the next patch a v8-only programming update.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>


Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # Lenovo ThinkPad T14s Gen 7 (Mahua)
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
