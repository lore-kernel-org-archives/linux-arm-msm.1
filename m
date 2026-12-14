Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241525;
	b=N5fjK6GuAYhNmP/OLzjfwRfqy1RdblV024VJpax5G477I9lhbC5CbbEGaXa1fkpYdZvm
	 VSCzOgy6gbShpWrshi7daJ5WT6YpjZamdem9c1N1K1+Bk23K6bnJODjABhJRjDWTfQknO
	 +kl2gKXnNqWX7g5gdkknA4ICje8dHHp9sQBs1JSgRI0UrHTALOnQtOkZbWIJjTajnjbVv
	 VD8CqqdT/n4+HVdOyVwRKk9iP02s5xObxZ0PQebght4OBuV57A0kgnRRuugNRM9ms60le
	 nHeJuPDs9T1RQX0deS/FmYDm8W5lsUzt6s8c6bUUbRmqdgVMnQ0c+BjC+lRKg0Ud5Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241525;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=;
	b=VqVqHMhIYC5+ohcqgZa2q3L/aVfi7jrW/zqkspqF9kUlVdiLZQmtjHBQ1JDmp7leT/8W
	 e9y0M4jyxAloxjP+Qhir7u93tXPQXmscJQlDKqTlgvrtl3zRfZClaFHYh42J3+1/fsQ8k
	 f2BVQMGuskztfMFDz7otycbDAWQ1TShBIxg3d+gH0WCHAxPBf6qBPYtBG2fvImg81gzIf
	 KvDtzyBD1rkl+0m7YRo4qDswD20+O6yda2sJg2i4mnyBxjaXCFQVDE3PdInPam/WaWc2J
	 Ti7phHS58s3faeXGzN7qpqKvkSx+65mZkZEm98hXP02VWpiD18tk+Xp9J82wyNpoDmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dbr7gIJK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G80PHmxu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A591D606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A591D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dbr7gIJK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G80PHmxu
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V7bT2831902
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:45:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=; b=Dbr7gIJKDlZsYpmw
	X6S8a8TQsEKau/sjFJvIO4ymqw/xKgczd9VduKxgTIAesKFmBO9XfF9vZ8XKvjRB
	4ZintldO1Ls7ZwJQJ/GER74EaoocUubZYfdfaJg3uGqu+aEZgEdtI28EM57hOdk3
	kL78Qme033IoNkumS1QoZDIV2zBPrWx+N1/0zgVvyGt2mKdcKFHdmYAzU1NM1Rrx
	JL2579kaSGULuUbWqG3+EO5iT4f+ZrXHt2Cy6CH5HWKpLvhBoL5k4R6rToB7cbhV
	a4ojQehoSGm2i9S5Q7WUnsP9b0smkSPYoU8IiRXP0UMC2Nbym9wm1Zm8yBeERMvf
	cWdRGg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrnc3d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:45:23 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b17eb5792so7008585a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241523; x=1797846323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=;
        b=G80PHmxu3wGTUyLxoWoP241UQW3FAUeb8lbnuIQskE84vvhuDVaE+kxE2oL6CyhmAK
         /oZsTIFPq2xR7OjddgFAaHMbXmFOspLtyds+aqiEYCYrfXVsgkhwqQFc3qoPZAX8ff15
         zgY81aJbjqiUnZTCZ36a+UNqC1nGGJRCT6REzXb5QLVbPx/posloTe92Xq/3gI4xJHrh
         sG2gGuDEATLyR0aGg3vyrckuRRG8fzMUgGi8VYzyAhdtxdXBk3fV11Cbb4HDDZSgwpWi
         jhkWozmis3xZ6AoLDqXPJ5TyupJyYYdAPqPf0jtf/op43p5yV/Q9KM14wnqRWiMjuluD
         oFMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241523; x=1797846323;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+sm0i8iJPWB3LSOUb4GKmNuTfA56FVR7X/mLHYKTjs=;
        b=VY9HNZwq17khQEKEFtHl80ohLdzpt0uiUvOwdQg/o8PnDigfutjDg6Sdq6WA+zTIZA
         NRL9oEf03jeLaXusHm5mA9oRMtaTmyJJzf3OHWln0CiE68JtWtpWGaDO55g0WOceT2zl
         I8FJ9U/Lc/D2KuI0fqqipebsS2bkW7uwJ2IvhS0sITzaT0qS0NUKerGS4GR67BXgHzzS
         +05VSvDtOEy3WCYpVT/QIGgX7RH+k1gtW/r5DcCnjcbakxJKwV2TvksvXHIbNRsxNpdM
         sGlABtnEWxap90pEvWZ8w78eBlREUQCN19yJLePUr+J2qjEbXG2pgLjtXmB3OmVsWbvl
         TfDQ==
X-Gm-Message-State: APuU4Z+j4K8mUZPJUk93jOHLUcDCdWKhZZUd9irD+rw2p7yXMBU6Bg1N
	gFyCVl3+1Rer0W+plR0Js8/CqQlEJRETsJVtg0jo8DshCPuO0wHIma07QowZMZr9kClCjMeHPwJ
	RFBnqfYyz5WK/oCK1XCpj/SCRcIDZvmJaqeLKT6iynWOVqytDsGS3ALeXpu3CUUHu3yu1
X-Gm-Gg: AZFdTZerPuUyAzDmzt8vHc7YEZGJDkDejURRp4+sPGcVmH9yPUODwM5N/ZboFewwRwv
	DiyJunPh9ELfqtBS0eiC0Q8y6iIRQw6jGoyYcRhfTlGCkl3hNSDSdP7jS9hu3t30bRaSpcy70+Z
	41VGPs1PpIqp0RUmhIMiKAgTSvChV3pVu8HMG/txKhXwZKH5QDxvJtcxIlJ8Rooet9G6pFreH7R
	d67JmyF4QeDYbRYguXhOMuw/vvFx+i7DQ7nAs6ClzBMjS2pkFc3HviCDflptwcqxdlCqVgn1Qyl
	uNl5d7QQS52cVVG1iD7QJlOd2hJ9/vz8CABEv7FEsiY4L/wbtUQlnTBcKNAnwwoLaddmUnw4b8G
	GQvhffqFXa2Oz8BibGj+1fp81PpHAGqKSGVumL/nBbdy9K7zpPDtOWPnayHp0MUl/kJgsFCI=
X-Received: by 2002:a05:620a:5398:20b0:949:aa1b:1243 with SMTP id af79cd13be357-94aef3a528fmr1476777985a.5.1797241522659;
        Mon, 14 Dec 2026 01:45:22 -0800 (PST)
X-Received: by 2002:a05:620a:5398:20b0:949:aa1b:1243 with SMTP id af79cd13be357-94aef3a528fmr1476773885a.5.1797241521967;
        Mon, 14 Dec 2026 01:45:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0f190csm1825953a12.29.2026.12.14.01.45.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:45:20 -0800 (PST)
Message-ID: <a66d4f82-dc95-46ba-968f-8731102a1e8b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:45:17 +0100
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
Subject: Re: [PATCH 4/5] clk: qcom: rpmh: Add support for RPMH clocks on
 Camano
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
 <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX8rBr1fQtWkmX
 OnIKIzXjYoAFJ0I5jVAax6LCKvPEYzk8xjsomNToDCnpEge5u8aLdw1EpS6Z+loIUvmh4RJ2oYE
 0xQi+jvbvS9zXP06E4SZ0hTFbI8xlQ8q4BKK8So9BinCpe3JJqOkYsCcrcCsBTke+6TMsgGEHcj
 2U0btKNrUaUg9ekyT9KR3R0E2u+hlAOIFWOfC227z3xspteBW1zcBsfwdZK/f9GfOZUGdxsX5IY
 /uOGnigxtq1aqH61e//3phr2waR3DoTdVusD/co4xiDIIIDlWu7go82Y71LpgogJqRO7yuEUUFW
 Dpb2TsFrtyNVm+Ncbhz0yqrFrw7RrcqLv70tLx373WIxCk7/KUKqeby1HmrX/bi/vnxXU1tnwPI
 iXJH4Az/dtN+LCqWpfp7AIE+W8u3ZV2uaUgNGgfbXQhhWywmUoM37nH72jIBR5Zp7WHdebn3Ucc
 x8x8zxRVTc4Cox39qpQ==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1fbab3 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: h0t3jebp64iaxGi3PZMuVn50YUqHkW-2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXzw+agSk2L+8P
 3LdKPyTA/z9DrO80nFFTkd8/k8YoSGV9BsXGhjWZW8sNsZQIa6IHS/mAepFOd1eo3SMEF7oqLWB
 1ce1HX5klLNNFbWyxFAgsPGbFpDzN/Q=
X-Proofpoint-ORIG-GUID: h0t3jebp64iaxGi3PZMuVn50YUqHkW-2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140038

On 12/14/26 8:17 AM, Aditya Choudhury wrote:
> Add support for RPMH clocks on Camano SoCs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
