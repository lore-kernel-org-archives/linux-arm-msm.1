Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725452;
	b=s0EnAxd7xkq5v8Ap46mNYrBoErePlMmUYVEo+mR1io2/av/pMTUI092hWNeQJKozZuXc
	 mQ0nwGrOjL/hw0DvUWpUTI1iZRFA8ciNZp5h9+PKNn8nGDo1CYFfDHDme9jAFUsEiW33G
	 qqoy6P+8Vc32+UpLJRRMUugMRtwJaC684Z1C4u4xpudWjldTIzxsu7jGDgYKCQ1s66M9u
	 v90kiFKeISR8LkBTVjEUgX5DNB6aWObmC9qgIHmpAWpbUZvzwb8kHb2yaQLu/wqkNR8ah
	 9kg+VPsGkjPnj58/Y7iW7uXAVssZ25TxfByiIauRLZpHvau5PmO5yFtOQLj2djSFJrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AolSKR9mCLVyJ7mT6pd0MHWT05rPqhFXIU7ZBHmhtq4=;
	b=EJo4RJ+dMw6SYuD1WhIaF5v0dAB6HADXmSC9ECKs56fz6lyZsw94zFeFWsFu9HOcAS/9
	 ssNqKxOTShoTMUWNk27UTdFTpAIlDh8kaAD/J5dq+LzHz0YaulbpwWBt/MTiIWXGon98i
	 3SD+f2QsxkHU+7zZvbV7zxpGI8emwUkb3WmwXlGUg2Qt1pj3PDPwJOloG78WpN4kMMTDc
	 5GO7xcfBRsOeT1C1KS9kdryexdNuN0Kb5/BkOaPqb7eGrx/O5tvMrNFwwwVUSjgwSU0cc
	 vaQy9itXIVv0GyrDOAEXs68H/EAR7NRuP2QF/XpvFS8HivrRLfLVHXNZGJHEm7pp8Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jfZKx5H/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSmK2lSm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB708606A335
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB708606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jfZKx5H/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSmK2lSm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G4VN226228
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:24:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=AolSKR9mCLVyJ7mT6pd0MHWT
	05rPqhFXIU7ZBHmhtq4=; b=jfZKx5H/3RkGI8fzf0bUA+EaIfXKL8bcGK9LDcvK
	SrId5DSS3vFHnIDjdwPOet28aBsj9y19Rk+hzaM2W/eU8VqhXXol4gMSBfXeiGWh
	1a4M0hCZZbdW+g7ODvz2l7oS9Mq6IyBmi1lSV+pQ1UzpWbe63+KJ8Or9LANsYaRa
	vrY3kmgSlKYYLuCTOgl0jD9Kp1Lu3bZ4rpr9rTOhL0VuHx3mSb4JJAhBhx62TNPr
	gG9dB+89Bu6bF3pAO0OgwY9zFg0GcxdYm/UztDpNmO7vb9EyMuw6oc993UWufRTL
	kaE87fd2DqiWnkfn34fnB1CEeL8UOhrvzAmfDl/x1CjG+A==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygevf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:24:11 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc36b97a77so519463137.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725450; x=1797330250; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AolSKR9mCLVyJ7mT6pd0MHWT05rPqhFXIU7ZBHmhtq4=;
        b=MSmK2lSmFHnzF94CTwx5V0pRALXW75LTVSi4K/37E9jH4PRfdjOxyV2QsIXfsKJTYK
         ZOBC12UuqydRUVAL+ZKvN7bI1+XS62dxqVEOJjr4D1zGUGoP38Lm0VQrzxZTKsXRG1fY
         GlvjIC3eUizp/+mkjyU2ZJQMyA4xhHh6SSFLMnU90pCEY9qnPQLBFxhNBvAR0qkGhKKO
         Q2Zt4t/hTXwQhQi+Nrr71PgrtQVUZIrhDbvAnxYMtuzJ0efOYvbUBqbUvlR/sp9/U/Cc
         FtpI6wJQfo2gY6huAo2eN25eotRBB3Mwl4V9ZAp9Zngk2qBEbHH0j3kzszbHPW1LqVIt
         igzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725450; x=1797330250;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AolSKR9mCLVyJ7mT6pd0MHWT05rPqhFXIU7ZBHmhtq4=;
        b=jV++8bpFqEh4zaQWpCDMInP+viKITcj/l7ooiifhkhR489vFjQr82r950EgCCRBSGO
         6fGVl1b5AWZklojMgWG35hRJn2vLfXUncXoLG9EUQs1c3y1TN46k8TWlHrnn/4dwSz6u
         bO2WcFtnQ5JymsHETOW+cKH9XzkJLEejpgVSx13uzLSk6b7EL9TtL3wPhbA1DZwYLuk6
         R3xg3Ri8wVVlzbQZkYZ+mEbcblsltq2TYiU/XlE86+hjDnim8z4cD4uNs40AnUeg7pqm
         SmKWyyuRSj4/f/MYTpI7EjIcgLr17HiFLSsTQs3ltMR3459/R3EBUGwrrTWUk+cIclAy
         AYDQ==
X-Forwarded-Encrypted: i=1; AL+hErFmmF1h+DQ87RW2GIJ9XSzvHDgpgghyX9b6u/noa9vM3JtMDeWiOvxkzWM1UAxFoBZcUEvwQ/mDZqrmAhan@vger.kernel.org
X-Gm-Message-State: AB4q+uH6Iywa6QDzsrbAA21jOJnBzSm4PsuZgKQAtrfb2RcaZY7yHiYX
	9uHjpwgeD1aIzl+rAJj4jNJjCfDMu3j5B4/f5TBSaXGs5gME+eEp7x9hIiiXBMWdMXZQ2pWeV0C
	lpRFX5tDZppvMVvz4lXk5lEAfvDiz9EsvBf9KytdpkWCvwqA0my341WqnEgo2PqWITo8K
X-Gm-Gg: AZFdTZcoTH6lDADIkEREKK1+dnylTvmozVMevi3xmBAldUYNTCHq/R868L/mXANpFnB
	seZxepgTZDQSATZ6yQhwBefrLqIoMt54nPAQrq2TyTATgwRSS2NHsidQSJz+frjBqbYcA2ouuG6
	iWlL2ZMVNNApc1G3Qo3E1W2gUbJufqG8G0L968ip7tfGQTORO5yaPrCw3Wy7f2C+sPdWRS/gi14
	sNAAIe2IC78lsgUz9M/O+o88SCZXIjRJdrA7FIHsZFsQt+EzlDsdhwfoPfkrSTQwSFPW9G3gY5P
	/bvixaFjccx8mzTMt6p6XFUvMLzvEWznNCstk32/+S/wD6JED/uPRG1/tU0Qz7mwVkJzIiLPLxH
	FWT5TcxYZ8BgW/M+ky3ahz5ebKkhaYFw4IgBXZMFG443dsX40Z+nZIqRKAtfy9A==
X-Received: by 2002:a67:f597:0:b0:7db:f18:732f with SMTP id ada2fe7eead31-7db0f187659mr4811060137.35.1796725449849;
        Tue, 08 Dec 2026 02:24:09 -0800 (PST)
X-Received: by 2002:a67:f597:0:b0:7db:f18:732f with SMTP id ada2fe7eead31-7db0f187659mr4811039137.35.1796725449214;
        Tue, 08 Dec 2026 02:24:09 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm31406369f8f.59.2026.12.08.02.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:08 -0800 (PST)
Date: Tue, 8 Dec 2026 12:24:07 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 4/4] arm64: dts: qcom: eliza: Add interconnects to
 camcc
Message-ID: <tz6imw3vtkb2bghqfjk4kd5jtemc4gxzkzz4amemhdkbddxzcp@osx2l32o2npp>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
 <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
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
In-Reply-To: <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX1nzl6xvkbqdI
 ncMi3hXhQgrCbvPTvd90NeHW9aAmPS8lE+RcH7nFbSaDXE4yepU8MSiWx+S8rPAh4SrUPV0TdgW
 0xqnZjHu/a/o9SZTC9e/Wmbfooh60+XNjZH6AFP5e4UWlgXFe9EcUiN5POHs3GEdqhofT+CO7LH
 oi5l0qQKCfUkq6Ia+1F7VTC3SC1ggpk7DoeLGdUNW7L1K+UCb9GSAA9SVizxoKdJcsvNN8QJxul
 DiCzTRWKzdrm48iAcKHR0pm2c64FCrKo9jTXiw5Si9pC+85GJIS+f4cUXHvJFUk7lcdy/gYCMEc
 aOzgZpVdfsLhDL4yC/vysd4LdrBZ0RrmIrGkFg2t9R0Kjqlc3VcYh4E+2Fte/Ys+RKS7qVUzJqh
 ZzcV61cbIwzT1wu7pdhSvhNC3oH5SSaK05zzYbgjaFYbRprLhmGl1tb5jl6wQS4vuVU9mFtxjz3
 zi+rBoXkyKrDF1455yA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX9K8tVjLs4B0x
 YMAZZqAs/z4rBvml8thapSv+iUeXuSmWy+8gWkS4PjorFE19YcH7lufhLF0K29e4VQdKv8y+faI
 nZgSsfGcn1xvAZD0WlM4051W6CpaRFc=
X-Proofpoint-GUID: 4ZCYjN7T-gSbLXv4BaOLe9UsGEg96Lee
X-Proofpoint-ORIG-GUID: 4ZCYjN7T-gSbLXv4BaOLe9UsGEg96Lee
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17dacb cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=e_6ESMNieJVN7PYDpIEA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

On 26-12-03 17:03:38, Wenmeng Liu wrote:
> Add the interconnect path for the camera clock controller, which is
> needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
