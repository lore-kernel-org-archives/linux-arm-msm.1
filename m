Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109550;
	b=WKMrlYvxnhuIRn+gF+AM3wNU3EWyYXLaV1QQQTMUeqGjf7mQL7u0DEGLj9lOcywL0MfZ
	 r6NSoQmx1uTFAMGQlXa9LMuSDHdk7BU/54TzutSaKj5Ye/kjTTgiGiv3UqDnvBXeqTfSE
	 45dz7VooJuyftNiiFiFWSTEigg+iGjWYmuHW4TS7x1q4YJtqkpQrZBX8kOCaJcrZWMFqp
	 0OvCfuyqTHA7NctizgLrGVvwWrmMGYBlm8g7f3SEtc7vlYpFG1jQQzP56E0SFmeSyjoFg
	 bXJ+ZfItgBUaHMAAF4yzhQJfIIy1wPLK9lo6VvL1TSUIjVfN8ycDr40+hN0QaHcwCCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z+zb77MAHYJyRYScTyLKNZi04hkUIeEQDquFub4q4z0=;
	b=UKUJ2vCugglvrF4TzTmdAcdsnb8q3gZO9ZO4WwtOHNzfV5ZnFkdUwW2UkJFjLRdALhYP
	 NDrjTPI4FtG4j1pekDm9GaE6Lwq7/N93f4sro80OMd3ZlvmJm6vM+aj80dpoI9Xg9qZZz
	 cA9YrKYf1reFL3ZvhCT/Yyv0vp5Ndqf2vSp2ly93ruVm+b2aXxh3pZnxaj8o9XNXirEtO
	 oEqPpVH4TBGeeAUxhlJVuJ59VE+jEYFbggvxfs9k+AWGd0nzswbmCmLlzIypOu81Z74Dw
	 Y/P3btZdp1SVre9fWG57yi5aLlvFh85zgvMYVrxgv4OidrRqlvscwFJNHKdLLt2ckiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU02XRkD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4A2jjjX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47688606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47688606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU02XRkD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4A2jjjX
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbDk1829984
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:05:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Z+zb77MAHYJyRYScTyLKNZi0
	4hkUIeEQDquFub4q4z0=; b=NU02XRkDo4sriyAVP/m3FCWTSN5Z9sMcXzzto60x
	pR3tT9jzgS7G7zJztqwqdqGAyTkIIoZXCXImy7rdaatDJ+W8Yc93V8v0O7PQarV5
	yyICnHuuw+8RxVvPlF+JNbuua6Zge6lmdm/mI2HblYkMXcsb0SxEeqtIr7wDp3sf
	tA6j0e9bVd6JDCvTxlPI7NLBfCiHJ6vZ7XVJpGAp7OjPdjJknZjpWrvg6Uw3is12
	VjRM1grIfF/76305ycCNKoIOyWbLAumy/ZsITDKNQNoBuATYDNZD5uEbVVCW3yqp
	uB598sPcY5xhcCozeaOyA1sqa5gwPqmyUl5Xnuhq8idQmQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh9g8j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:05:47 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5383d650f2dso49461021cf.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 13:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797109547; x=1797714347; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z+zb77MAHYJyRYScTyLKNZi04hkUIeEQDquFub4q4z0=;
        b=S4A2jjjXsbn+Da7lm3+l8whf8MCxBd1Ffg2xz3BBEQvhMdFCHej3jldG5NoBEE1WFE
         vtA6XVi2CGbQKvtDJ6NE0PfXOmH2mknc0x3y6rWTS8HScpoFAy5axJlFY5olSath7Urf
         YsuBEHYKGHa7SOr6qgSWcUJsRkS9dkKnxaU7NpdLVRz/qmn4j/iWnhqAwKnGlQJLaYl7
         VuU1i5Wj1aTeMjp2zvHoNEg+bArykhqUqEHKP76iblrS4hUOTQooOfnG3RV9bRit2dpV
         TkDpRHQJ1uJCgLcrp/nh+Qwvpgea8Qf2PCp7BqO9/3IMMKzLBIWkKHhbHnbZC9gfwaWE
         6XeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797109547; x=1797714347;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+zb77MAHYJyRYScTyLKNZi04hkUIeEQDquFub4q4z0=;
        b=S7+Tnx3WMtqth1jhhV4HCcBznq1j47od7j74B/P7x3MV7k1E39fN65l642SiFfzGU2
         4fdP++Nqe9dnrJpCM4T15P4+ZrSyv+mjb8I/lPjHPZNO1Di12BMwJjbmpZ+gG89WYX1b
         +dB0D1w+dHxPdBxVXdGKL8wT7CTqOQAqkZx41Gjt+iMuhRVF+LVdsLA1JOHSWLnMb5Wj
         mq9nGn1GPNFSDeQRa3arz8a4DJ7Ryzr6UNcogA65atkoZHvRPAqz1CculMcU+2dG62gj
         soBmrUNIUpC4BNJUUPR6QBJm7IilGLYkAUyJn85MnQxGXydBiQnsQUxFMPLSfpVKpJbt
         GSCw==
X-Forwarded-Encrypted: i=1; AL+hErHCgb01EUg8bBhX5d76c1hB/csuO2NV0pKKpJXbTZXxQealgEa32SEGK3styEiRKPWL/LdLBAmdGoPfWxZx@vger.kernel.org
X-Gm-Message-State: APuU4Z8BabBqCIqr9oe+RhF42mQIkiXyblC04U+TbiK2PnhQXc3O49f3
	EZNMPuyJgmI4X3XajQ/kuLWjAnejtL8jyVJZvLroayRJ+Po4zxe/wkm/yRT4bDRwgmymWMzAmdx
	fNO9mglYy2qLTUlvarnfjX+UcjevzgDThURSuOs37O954TKTmK/2oQhIyzPzQ8ZWI/JCG
X-Gm-Gg: AZFdTZe/yM/hI7RDYud86J/SZf7qoWMKf38RYjql58bXm047kxIyhRwKlEcoJagiJUp
	HB6cikEzqjN0iL2nF3WF47dR73Qnbe0SXf96gbaF+N0fMe46W6kTbAs878wmknpmd1MfE5X4kaz
	8G5Jk5Z1AImhNfhfQcWMfoGof/6C/BhKJsZW2VLgCkpUKAUxlRPtDA8jbloyGxA0dJrpMDJzryD
	vFF4nIzbkQzlk01sWtFdfZxXjstxY7YYDHlM2peO2nRGhHghtI/SWo4dlcuZPmHHJUNnhxy07Bd
	SpwEtEsNhHY61wcUjpyK+clTtCmgWmdgvoz++yPzki2ulTMIWbnHTSjU3XD1c1sba3PRhk3SwIj
	G3nSMYZ7aKPY5+PdqtFJ6OjM5G+GUXQiHIRV/zBke483ASZ42hHDfCRq0Qnv/8zdCSRS84sJl
X-Received: by 2002:a05:622a:1e97:b0:55e:b05f:2e13 with SMTP id d75a77b69052e-55eb05f2eb3mr14668791cf.73.1797109547351;
        Sat, 12 Dec 2026 13:05:47 -0800 (PST)
X-Received: by 2002:a05:622a:1e97:b0:55e:b05f:2e13 with SMTP id d75a77b69052e-55eb05f2eb3mr14668371cf.73.1797109546768;
        Sat, 12 Dec 2026 13:05:46 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e61c362fc9sm608414f8f.52.2026.12.12.13.05.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:05:46 -0800 (PST)
Date: Sat, 12 Dec 2026 23:05:43 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: marco.mattiolo@runbox.com
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-input@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        David Heidelberg <david@ixit.cz>
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sdm845-google-crosshatch: Add
 touchscreen support
Message-ID: <kgzf3eay6iaafhc3r6uddslfupo7tsqqhjrbvgb6gimrg7h2f2@r6pfpqtyqzkn>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
 <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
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
In-Reply-To: <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NCBTYWx0ZWRfX9rfGfz5W4f7m
 c19zohR7J3e+pXrJ3rZcUfKAGD99krvt8630+9A0loarO7D8sCrde60d63S9TOogM/ainxXwd0X
 IdaRVogQTAE2YAAiPenFw4LHk5QTJ9r/O6Z/0SEj1IqLjP+4rRK5lzjGp9MiCv8jVmBaD+Mh3pu
 4CpN87TkR+cQU0KLgsXbyaqvq9Byqn0qqYz+JX8fsj71nhXUVzwstO0U0hATFSwjcF7bsKkU/1Q
 5pxH/qAYEd71P93CZwh2TM8oJ5vD5+UqcvTaVtD+VN4IcudMX2cmIQBssYFTaBvlqzjSuuNGH0E
 NmG+0w5rxNtQCSBIXet9XRfrusANAA3UM4YWDuTWgijE9HTHVZr0XqZ666KzKzGjxJJ7D3g/64F
 YCvGZUZ+zcKIKofcgcPUFQwF1yqcphnU/JY1OTTKhHxnIQXOQcW7H0F7Po+38dpf2Pi7PkFW/O9
 lsiHlsEH7K7G17D18sA==
X-Proofpoint-GUID: UbMhlI3LW1uzBs-_lqUyt4bT1ooVc_wN
X-Proofpoint-ORIG-GUID: UbMhlI3LW1uzBs-_lqUyt4bT1ooVc_wN
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1db72c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=7DrQrguiAAAA:8 a=EUspDBNiAAAA:8 a=p4HHUup9k92wg9ds5yoA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22 a=5p0t1moz68ydotlU2Z85:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NCBTYWx0ZWRfX+jfyCVzvQSro
 QeGtzGVdmo4Z/Td7PpPuKy83vlTiqDiEjWqBaf3o4Q9c3SkeGS2OFVvLzMTdbkisEXjcscb2VqD
 NFCSwNoKVkgQ+tshS/LbHlUMZx7Whw0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120084

On 26-12-12 19:23:21, Marco Mattiolo via B4 Relay wrote:
> From: Marco Mattiolo <marco.mattiolo@runbox.com>
> 
> Add support for the Samsung S6SY761X touchscreen controller connected
> on I2C bus.
> 
> Suggested-by: David Heidelberg <david@ixit.cz>
> Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
