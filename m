Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514960;
	b=c2nHAuFichxrat5kNIZSgmTuvkAfwhgfQSdOoingJKcU8crx82zlNkzV5Y1lo5D7/Ypy
	 kvRu0RnkV+6eScLFR4P1NrlMhJrOMbn5gmQeHtKW+qUsQMyAVY+JsDdWE8TqrxkIqEzU9
	 S0sDSGuwnc4J5dZrY1ipnKZ0XJve5OJdllh7fbrmNhnkSwDobvUC8xiEtIwg/ggENsMho
	 JCcvtaeXc5iy3G98/4IPwm6fHsMYfG9a87xJ6kRDfBO/ao3H05YEKWTklKgQJVgAWEK+e
	 mmuXDHBFb1H5cFKTnPfBU8tKJO442XAQ4+M4jbU2o77ObnsS4i1Iv/qnTF8tEeYORXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RxMFFpDzQD70AQmAjgMJhxvhm1ruQgREkw3LCeaZxl0=;
	b=cFxYJcbru6sdy7/82cT0AUfc5pbsFf7/zRgo6zfiwUlMSlT1d3ZwEyKufRJPVVZ2Igf6
	 W40KfEGmc5VrFTxhZOJxhZDEYfElKsc8toNpejuL20xQMX6ppCNWX7cHqeJlj3TywQhk8
	 AemrsYyxIJqBBMDsriHk2EuWuCUQ5aoB3mLMfVLxSgkj3farLDu81JikSxcwW4DVWGkIF
	 vQF0i4YemxwA/C7arf6nC0ZwNc6XL694CFjFLonFakNWL2gs2HH2Z2TTXmCnPPAcoS8Mh
	 K29NsmpmbzxOJu8GKu2+gRuKY4g+GxBmXxp8HPtp+gwYuaad8Bdil4l5D37zrzQifqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmSvJOAR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f6JEMGz9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12A7606A68C
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12A7606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmSvJOAR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f6JEMGz9
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQTfd2375830
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:42:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=RxMFFpDzQD70AQmAjgMJhxvh
	m1ruQgREkw3LCeaZxl0=; b=lmSvJOAR++2MWXqzIdxkSGKgyura/it3xv2VXKAw
	TmxCygyGunPPrWcn0IFfMa2pVPnj4FdmVm+rc4DUqmLDt6orOUBoILP5c6xMewXX
	Tjxe+ULbct2FMmWeF9FcI0Ul7G2xmyesL03gUT449IrW3CdsZM9IatmTyGAt6jpr
	PcgxMLUBT/e3/UWz16hvbatZfkMfmMQ6QoJKI6izpumq+zyAqCmTecdS1IKpjYe2
	aD7EpVBh04ubQ8FMZd7XXnLo6R2nO2DLzleBSxR5/S40EzI5gfXpZq1qrSQIzt02
	7wb39dFIXJjvlCrdt8m2s0dmPYFQD2kT4iQCr5/+srLKIg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cjv2t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:42:36 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a18605734cso81488241.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514955; x=1798119755; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RxMFFpDzQD70AQmAjgMJhxvhm1ruQgREkw3LCeaZxl0=;
        b=f6JEMGz9GG1eGmKzLTTnFv4VtZJgi8B+XH7AFG4pWt9+yDcN1qsgrG1KoTMfOKh6pw
         IBlnJjxZmmqPS7EKCgrxREUOIXx9iv4WUtmxV2u6LzcgGWHsCFj7rVpMxg11LFtsJyFR
         zqNvEa4jqfJ+d0sR+/LJoT/0FBiFaMOKHQQO6lxeLJjfxBv+qVsBvoEWgLFaHHqWCD2a
         SOZVGgRvH63EmqwJKcvC4byme+bN8NJRIjUZbOH9qQxG1AQhNnpgiFMQNDx7PaSeOd5g
         oa/10cch6ypc3QevjYcY4C1cKMM8PUYrF5nsjPvQwlQ91POBz60y8yXrPBiRCrxnk9R9
         1qsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514955; x=1798119755;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxMFFpDzQD70AQmAjgMJhxvhm1ruQgREkw3LCeaZxl0=;
        b=UCu4PTCauesA0SykwobwVTHm7C8z5Or+YRQSutUKRRuRAdsODXAQlR25CHc1TbB1jO
         Rfl4rd2UsHGkoM5nDXXKSKNnygieygoskc9ghF0pTEjc+uO85loiFTpxiutkW30oIXeL
         C8vzPIxxtg6H7Y3UiFmNYeNB62ZSPjvSldDL2S7teB5dLWKpl+OdqBYtjk1o9uDKr8uv
         vk2bcX0vVjlskxjGwWZDqvV9lyK/3UpiMRxSytye4pNKlFddRf0pMg6eqd8cNDxjEw9N
         I+4ljQu/uRVF8QUKKK1mfvh1Y/qQdnq4qBDTKOU9DAz9C2MOU3Re9ckgJN38FK4PTYBr
         t1Pg==
X-Forwarded-Encrypted: i=1; AL+hErHZBMiUkNwDnguja6O911HjNm0cg8YoutdysFe35NYc2l0jfmr/fsDuPEKOpdVMnvBH+06s8mAINlYGh5/i@vger.kernel.org
X-Gm-Message-State: AB4q+uGfvkIkdP9rV51WkEusRRu6dXdR8qCW/Im7COEVBjQnKxY02zyx
	IXVN6Yp8JvqZK5W/+vtUThAnu3ICEEj4Ktj8+Ex/pHCkiqOnEeAxmM88rxqPLvAP18nNowQ6ZOl
	FObvUoG3G4IKRxmnyLpLN8+hnJgLKr1HLekJI2JQJbm/4yfCK6JwOcQqtydKUscfS2kBa
X-Gm-Gg: AZFdTZeSPxdUvRWtPjVurNtcWDUJT0FupU5KIWfuRH3QtImOK24f6X8pWPE/5z49D5g
	km+EPSTkeuxIfaHVIVuo6+Gdz0OSq76S73f+j+W8WMtAfZQLCB9sdvSqPzz0IRto7SnPzM1PqTb
	cNVS7g/nzAn1aMI5s+61o4JR/x42Kdm/rLVb+J1yg2ezAV2JQiG4P13uULY9x6VbUz7JE47B/O6
	1iLcydEiMD/s2F0B5CdcMLD6weE8VTBrH6N5+wmysFLzsDw+dvUbkNQYLbaV30ByqJWC91qq7Lu
	CGYrxlr1rpDjm21ib3CvTFXLNAIPq/It1jBX+j8JBWd36Ot6Ie6vniHAXH52z00Xi4Duuz4Mf/4
	FYeM3mDrR+SvM4yJ7wj7alJ7DRITYdiYd9wqUn5MjSTDLdaCp0Xvb0/dNaLQ9m6iJ27LIhn+fzK
	51
X-Received: by 2002:a05:6102:5689:b0:7d2:d194:3dd7 with SMTP id ada2fe7eead31-7dd6c348e17mr466722137.36.1797514954950;
        Thu, 17 Dec 2026 05:42:34 -0800 (PST)
X-Received: by 2002:a05:6102:5689:b0:7d2:d194:3dd7 with SMTP id ada2fe7eead31-7dd6c348e17mr466708137.36.1797514954337;
        Thu, 17 Dec 2026 05:42:34 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm291146985e9.4.2026.12.17.05.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:42:33 -0800 (PST)
Date: Thu, 17 Dec 2026 15:42:31 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 04/12] clk: qcom: dispcc0/1-nord: Add support for Seca
Message-ID: <homkktwonlrmrqmdqxznvnbrlptobpdlgrcluy4pcm6dlyqyw5@b5st6ae5rtut>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-4-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-4-9ecfc2684fc9@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX12Kz5j/57ev2
 PalMwjFwm8ftabT+MCxD9vFYmlnNN9Dmf/TTXVgxgCyjrn7pt4vxEotLbIs6oKP10lTd4DFbCc9
 SvdD4aqhvPqyxQJkEWgczePeAROxzVk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX4KIqWXpWkR6M
 dLRpjp2Y7tow+0kePTy7Bgcv7UywQJKQq28DtS4Opv41uuFs21DayuV5vOKwm0qtVW2ouKTna99
 uofzwibyI/s5PXruYUZuNM771J4EQxECh9MRHGhSQnfaLhoh1Np8gNF94u8YdE6BB2g82lUwArT
 TKDDEvb0Bd4p0+zNxylY801TCkzNJ4zKC35bPyQUkHz0nWXIPcHlaHQbYd/0FYVNU+GWzuy9801
 GKbda3FgmBDlsFyr1YVUIP2o5f+PYSmQPzEdn/ofVwUFBCQO/eAd9uPK14x2MuBdWCT4ZwtDHFb
 FyR9AvUzPa3HGIixJxoobpg8kLT9pQwP8tbnyfACss/G9jRFFB7okpllvycXxv6vs7JRjqqhCGN
 cNUAVFiLDfpObH1YKV7oKsGMOgxzokN1WGg6VB0MCqqRLiYjTTd6eKOhYUt1Wyux95PpU+2RrM0
 Eey2kJlUNd85cqwy3Pg==
X-Proofpoint-ORIG-GUID: YGzGH3tphbYXR86HXo4DsVvmBmAvwNzo
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23e6cc cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ED2ItMzxKs9l_-SZtz0A:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: YGzGH3tphbYXR86HXo4DsVvmBmAvwNzo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 09:26:06, Taniya Das wrote:
> The Seca SoC carries the same two display clock controllers as Qualcomm
> Nord, with an identical register layout and clock topology. Reuse the Nord
> display clock controller drivers for Seca by adding the Seca
> compatibles to their match tables, and extend the Kconfig help text to
> mention Seca.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
