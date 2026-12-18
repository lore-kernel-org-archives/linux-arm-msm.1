Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590122;
	b=A+mng8eKKbFrflNtu4xBdsV59lWULIA5ivkhGMDBgqHKNwMTap3ERW1AfirH5elUAiWg
	 k+XUk9tOzwQZJrP9oagFi2SfAdxUtwQgpq1l6mTk3jg39CiAIfIkelK/8WbYdMZYrtFkb
	 m/mik4RNMcjWNvx3yGWehtwogSH+m7VcmSyBAA73QH3j/C2EKppxA3FnjzY7MYcy7sknI
	 4i++cBEENWoeKOqdHB+CMgZ+DB1ppOjT4xooVjXIpFM6OJ32LeRnOgbH4Kvr04EZCH3Xr
	 DeKalIGCMFmwNFIA+067Aroa3C0FBlCwqgeAOaIpLeAOzmgn8va7wv+Gffg432OQRlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eRDme8+n62EWKJTBook0B0oUVgMIUeu75SIe+Jpwn8A=;
	b=AOGNDLzWJaBKdczkeqCop4fBF/vahHGmpv7Preb3AbhZCYuD/KTpBiS9M2Y5AllLevzI
	 F7uWd0vb5JYKc3PAPgzmw1vPGG8hJl2oeN6U0sDdEm+Yz66w52ic/OZNzvz8khJbp3S3t
	 NZ0PK7Q4ogNM+dvX2O/LI2GDiptx/EypMu2SPL13R/Y4EmSH1TcjxcwEDguVsWzkqYudJ
	 YvTgcdSAIBZCrqxILSXINLjTnZ5P1XRYPfK8kwDS2y9TNDYWQRj5ps3mjsK/HYqpOjjTY
	 FV0u0EMMHcVk86DBSLryMKmrHOvzPK9D4FmGJ7AjeTj9LPYhyhkheApWKmLEs2ydAhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aLTeTLtw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UzV69zoa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66235606A332
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66235606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aLTeTLtw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UzV69zoa
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QDAl2015948
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:35:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eRDme8+n62EWKJTBook0B0oUVgMIUeu75SIe+Jpwn8A=; b=aLTeTLtwn6DqArdq
	jrdcUUj9NOIgF83giQbHfJ/FzkL9GbdTvCE6ibPNqchtfEANo9WyuqxrMMeVotes
	z5LY8NsbZWXynhpp0Qr8Zic8iMfVphwjmJfC7vCpp3FmBk83jhU7n7Phm0LajhgT
	Z7wMwrhRpj2XDyEryNECTKRY5I/QS82wtfz3duXU0K0uxftsqvZareqJtQPCe5KE
	M0WZUra9lklhS9uyVP6hTmemNkBL8jDXCGkT+ZRPgJdsy8R/voFoc35uEMulPOSp
	mFDsgBZWNCkNxbsbaSfXe73UIVUyVbcyi3IG/tloZgp9o3A6WllGnIF6yEcW0Wf5
	8RE40w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab80w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:35:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b3ed724ecso53680685a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590120; x=1798194920; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eRDme8+n62EWKJTBook0B0oUVgMIUeu75SIe+Jpwn8A=;
        b=UzV69zoanXGlT7Q2mNJQtyZG/VG/97aYyURBzX0I/VOGVoZPXTIHnbVry/WPZxZFUT
         O5SdXfevV5DtL4grZGJWQzqhOrBB/0S9YvhYdXOrZdtMS4Qkn5gKxgkwKZU1xVxCsBi0
         RKi52e7Ke7dLHyMDDvKc61F1+2V0gpgvR0aZ5GgASEc039xKlj5qG6Nz6O4ql+gfs9YK
         /lQqZMSEKDZKzCn01E3rvqhzElfx2YOCs7OA97ojIWd2pmAJ6Z/bvY48w315jSFo3rdy
         /An2kLA/9aQn660RBeJlR/Z6BiESDWOr7trndCbc/kghBlhXABggqncMH3eopJdN3DA8
         ycmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590120; x=1798194920;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eRDme8+n62EWKJTBook0B0oUVgMIUeu75SIe+Jpwn8A=;
        b=h7toqudspeqRD0CE+G2M89WXsKnmLg8VQw8Yu6e2yCa+J5lq2F6xS+qdmUDcrDergq
         nO0gTc7f+MOKKIXgSQwbWBxST17F+fU8v/GyGKFcuWnYasb5f/uxxdu6vESge06cnUne
         1dqfkKIs/2noOLN849d0CmxlKjgm01fnFjUTHVJEFer9gahuijOlTBRN9r8qfyePqt0f
         9DaLzjvl/b+zeO2RFl7AO5yvg7WY3yHqASFGYqWtWJgUUTOfpeHyg08x9v8maOhIDGRz
         iPep3DiZt1G+mVbDInUNx/MfUpCeIbzjZYcYt6Ec9q/hSTWHTB2t1WVDvpVVRWNZq4R/
         OY/A==
X-Gm-Message-State: AB4q+uGUwA1ZOpJ65Ql0Ocadjr+sslf8KezEdnwn1jngvUDlvT6cYtfs
	XEvWd0JFV/WIa39I0PWMByTxBDs4oKe/AXd2CiIDvWqsGny9TE2x2yu5lxEnnKmwmMBGG6mJyk+
	OAxOIJjiuoqGicTNJiPh8ARfiy9wKQdTcyT/hzvQSu2RVFZ3BVNm3IynirLxju08ZUw8n
X-Gm-Gg: AZFdTZeePAwLWeVWjOoAnJ1fpOfx9iXZPCCaNMWGGgfS7jXbJK+EF0JKhBWU4Ph4Z9R
	7uIy7laQDiYGQSczi9epjRlX2SnTOBVpGCPVyI9Mq5LkweGNz9VB1PFvUXrnwmx6tfka0EqRZpp
	1PgTWtSKgN1eZIckEjvEFl4YEMPQUl8k52QO9Ax3fVjvgw5FggGbAjKFoFCqB/n5e6Okhuvysbk
	rdScQ3IHuwFJ+3sgkWKMGiIcX/bFhb+9ZkpK+9+r0AETcQM710EDST1H9yvGjOARULfBf9NN4gt
	diYrV97bebbTGcv3Zsc9k4JqKBdf2Cl2s8nHv8lFGW/9xhGv2AOBCxmqRtPT7Tt2C2DBMyQt/7t
	I1za/ausUqnTv4yQYNOXHElyp5NRjFw4AWJzDyjiVEStesS5vnIZyagWapMi7XTYhT5ZTXUt72U
	UUz3PueA==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr811304685a.6.1797590119696;
        Fri, 18 Dec 2026 02:35:19 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr811300285a.6.1797590119179;
        Fri, 18 Dec 2026 02:35:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2572090a12.23.2026.12.18.02.35.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:35:17 -0800 (PST)
Message-ID: <63f87068-40e2-4890-8b8b-c42b49955c04@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:35:13 +0100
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
Subject: Re: [PATCH v4 11/17] phy: qcom-ipq806x-usb: add MSM8974 HS PHY
 support
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
 <20261218-msm8974-usb3-v4-11-c57330e55b5e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-11-c57330e55b5e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b250c69 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=I4JqT_JKeNvEc4xLBk8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXzFkbiVc0Uw4i
 5EddJwvv708YCx1Jt6kxkXlVgc32KLFR2GLM+hJkuo/Fmhu/1jhubOaYlpvPd6zZ7eSlCKUTD9X
 XQiukgy+dyAXes3vEGswwaT/YIVqWLM=
X-Proofpoint-GUID: CLmTrG43Uvs4XS2uSNZaFJCkvClxf97h
X-Proofpoint-ORIG-GUID: CLmTrG43Uvs4XS2uSNZaFJCkvClxf97h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX7E/3aX/jUFuE
 6VVxObjt2oM3sbEsDOR7hvgaphtG9BM3oNJUZd6UfYOeivHZV5UxKwKd5gyCx/pRS+PSdR6WxyY
 JS7S6tWkiNTpziEO+RDSyVTBZKByDk8h5nFBNr6KVcun3Lo812P22Ti2VnARBjPiooqa6dIi6fp
 FW0ZdMIBXggf0myxdHAqUJ7cXOl4FjzCNYa8Fqt32uJERGMSb6nUtVlot4mgmXdSIFqYlv0kmfn
 q/Mot2rvQKW2+i8UEN4+2hNKYvix/L5963ayNpC3CYPy9/+XpNxp1hxzRnOdGIBcXUSAH+GTen7
 OAUWZdqhl/bxMtwoRAmBA3kjDrSXw7LVnzyy1XReVh8791sBP7lnYe7Knf5PeYk/nDLbZKJQdgx
 +WAg3pOSrhksD3iLbuy4rCiyFOyGVbkJr2DvXI60d7YEpypyL+h/HLk3ewAvim5kmLGqH6DK/3C
 wis0cxkIx77a5ugrL9Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041

On 12/18/26 7:09 AM, Dmitry Baryshkov wrote:
> The MSM8974 DWC3 wrapper embeds the same generation of QSCRATCH
> controlled Synopsys 28nm HS PHY as IPQ806x, but the driver only knows
> the IPQ806x variants, so on MSM8974 the controller runs on whatever
> PHY state the bootloader left behind.
> 
> Add the qcom,msm8974-usb-phy-hs compatible with its own init sequence,
> following the vendor kernel. Unlike the IPQ806x one, it must not
> overwrite the whole PHY_CTRL register, as the power-on values of the
> reference frequency selection straps have to be preserved. Only enable
> the UTMI clock, release the active-low DP/DM MPM clamp, signal VBUS
> valid towards the link and disable retention, then program the
> SoC-specific PHY tuning parameters.
> 
> The reference of the MSM8974 HS PHY is the CXO, which runs at a fixed
> rate, so set the reference rate only when the platform data specifies
> one.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
