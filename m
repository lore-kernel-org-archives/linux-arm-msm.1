Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582222;
	b=CDuxvjtsjXUeld7Ce4Wkc48FOdVcukQNgsXPAq3cmJzipBmd7PiYuZoKwT7DiFBdx5ZF
	 zvRT1tHRTExSnTnEfXGFFz377eIqdO20gvOf5xmHdloClEc7hUAD8CIND9nU9QZXxuvkx
	 sbY++2yZPzfV9Nqm92d/76zjU6zJfLXhtWXip89KqLUVc76qfSpjmXP6Di0hnYls/T7fE
	 H/xhxhR2oWWSS1T16RTl8Wf5EePtWTP7D8O6aBhS6k0Z5xXSz6uFgerO84o0VtAxtOLRZ
	 HP2m4LgXJEybyGD4/vNiXelFaNZMa5cTAp9SXFlwckDEhZEXJGWkjJmBl0tO5Y5P56w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582222;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
	b=jg2YjtQrlNqPNIIkR3vqm01NK2drCu8dZcC3fJBNCNFsxZGyGCewIed+yS4gdshOAnjX
	 Da5p6Uf/9Gk7QTVNnbkvz2RGrhokS4DGxWbp4gnCA5KLxFTnUiTMFV224nJQUCNOC+z1+
	 Q0G0J/3qI6oTrDT6LZYttfwCPY9Bb/MkXqU0xLZltzicP6ahSkx1iezJYB5/cec2XU9O5
	 KvnqHOFfbZZJBxoATacUApnBKUGrWsaz+4eFdVC05LvZJfUkGrEzeOm405yDfLCxofmWY
	 aj/RA4yXR1PFpuT9PyGMPWs0+Xfxq+Xo1GLSB989ZELKj+CwzokFeAQhuw87nH68hzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVRRnhYC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PqbaRoQl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34394606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34394606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVRRnhYC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PqbaRoQl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PonQ4064034
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:23:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XvdkgkRlJK8QxzRJVXZClty4
	MuZUP+WjSeSKR1RWDto=; b=LVRRnhYC8TPFoTB9HW8rfEIulySn+jSmqyIRotpq
	J+d4gWysCrWbMBlWBqIRPPjsbyYqGjyx6CAe0Jh8yY4rOIrCFdcPgiOXCmLJ/S3d
	uS4eTE1QJhiCdM/tIseYnJAMzNeLreYjtVAihQYla2CqFTON60RtSLqg/y4n7WLl
	LcBHP2fuSGqVupmYTAgXZI44MkG9+Hlf42mt5tB/0ClvH91VenuKiZHYz64Bzo7U
	SMRoh4+X8MFu7WkmNC8WpsRA+9pZ5sK3t7LG7OtDuBmA3k9uSGoIGHIHuRhxst58
	0cV601f3OFI/StA93eBldXqs8rukiwooFvcpDKiwjgteIw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8ydb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:23:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b03c45677so349846485a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582220; x=1798187020; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
        b=PqbaRoQlHzF6EVXk68S4rwLNNBArwTxv+4B9hsAZ3E70XS3XFjl0acodWWAduxBmC/
         bnXha8Q73lc5zqOmdVFqs/RfKCxESnX/waFIoiokZix3knuOKeatQm41Zjh2FY4uRVEe
         4RruvFEzURvTILyQ+KSaYH/6OGL0BzzSIr+yx6r/+NMiN0KXG9vu2VN6Rl+oGr8XiApd
         JX/Yura8VBnfUNElNzDAXT56UP2VclKNMVZh26hg2XwVBfFwU3OT47AubuEbrTvdeq4O
         ag6TtSv/cfxJmRJXVrW4PV9VptVlYUpcZovtPMsADtha0XJ//J+tBhwmMknY4x/bhQI/
         15Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582220; x=1798187020;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
        b=rFIzFQg/rHsDmXi+En9ob7NopYyekndfzoKHgj2fd++QqCHSDxkGLUZ+UaSHifvbwa
         SxCctdAv8ZV32bvANMWeB65MeTaxCIMgaLhrlfhpm57vHbeAzDY5cPyeBeL1ccC0Kd5F
         CQdzfaVIZk16iXRdZeLuX1mupXf+xkmzKNPfXwGwPw7WdjazDAwaJfQR8BGT2aPB2aeG
         q7LYSA5L7rdXHIqNTLHrUdzfApE+9x4vCnEtTEoumyH4954RLMcqwlnGSlRdVEhH/DqU
         W3//qGngAEEJ4LKaPmW9ibKiTjpPuYwJkwdfqaa3Mx29L29QveEIylN6wHUOtE4oKfsn
         HRsg==
X-Forwarded-Encrypted: i=1; AL+hErFqx3blnLy+R86VSnyc2IuJ1nxeBzoYOodlnQLymkbbhw01gH7ffGzWhGs22XCsde58RofLQrvdXeqf7Yc2@vger.kernel.org
X-Gm-Message-State: AB4q+uGjUUr6h+EePs22a926ORHTS+kDdZJZXGNGsZLPZhHevJsK2kQP
	9nvz0PQNIBIDA4268VF1ZtXHVhnl2hvQS3bMtq4BJ2w2W5LbjF3fecTHjVkqI3YYMDA4k2ACCyv
	spo9+Fm9d4aqMqPfXP8EulO2Pbv0Fbp1wG85MwzeQxPztOA5Ivd45+KatVOrAeqawnJ+d
X-Gm-Gg: AZFdTZd24EsxaklEvpzHnUjoQi4zYBr3TkCFeJ/5hJTmB7r3fPy6jQQU3BVypz6noyN
	hNH3ZXtKliF7G+lwPoNjKzoHT7N0VHck8GyE+whNMAQC5mBEKBSmTYd/Trkw7cQmldhq5DsKRvt
	xyAJETjdwk6cbhwGyMDkoMqUlI25reUwbxq1AZ4Zq56b74nc6Gd+omEhHHRmha1TfsEXJ6eFHPe
	GePU+KEL2JEtkrjZGDjroiDwZZRJEdZpS1051/Wc4aTRrfgziZogTOaANv1Gox/WuFO8Ilbvz/d
	avtV2N+QGkUTlVpao+2VHNkcRnvKdP/vfwb/H/jXxbsPoJ3Mlq2YhgojpNSHJdW4zFMbu5YbzFa
	3cttB+pdzr1/atcEs+Y5pEANx2EZMoEZu+2oMeSLxm8x5JHUJSz2no4wKvpNgq8xYVgPYHNGpmT
	Q=
X-Received: by 2002:a05:620a:4448:b0:94c:998a:1214 with SMTP id af79cd13be357-94f13364708mr839432885a.75.1797582220365;
        Fri, 18 Dec 2026 00:23:40 -0800 (PST)
X-Received: by 2002:a05:620a:4448:b0:94c:998a:1214 with SMTP id af79cd13be357-94f13364708mr839425085a.75.1797582219706;
        Fri, 18 Dec 2026 00:23:39 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec982a2dcbsm7436836f8f.57.2026.12.18.00.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:23:38 -0800 (PST)
Date: Fri, 18 Dec 2026 10:23:36 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
Message-ID: <bix4mmkbhwdfbxugu3ijaimijmgokm5lka7edplkeqfyh4xpiv@jogi7uwx5b77>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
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
In-Reply-To: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXxW+WMbpW9QpI
 sC0Vy9Hqxl4VseVK3VSPkUpSyz0LFJwg+y88lFLNJVs98rzAxSFyq3Z4L27InbOoxkex6RqGklB
 BImlsvo61aZWF6upQEF3495yy/mnmdA=
X-Proofpoint-GUID: pl4qOgSSgawBodYhu0JN8v9ikghocsQX
X-Proofpoint-ORIG-GUID: pl4qOgSSgawBodYhu0JN8v9ikghocsQX
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24ed8d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=2EMTYWiyvM6wCbhyeOsA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX1HZpTCKztthl
 ITyQ9+6sr754hMmsbIAW2B03SzwlRHiUq47d7km2KZ48h29uVyZkJbs2gMwaMAbLHitBvpu793e
 YepCJ+ZhsuEoOihW+rcorKX2ofEhNKDIOj69u1Mi1hT7CuR8pG8VWISzsK7sqiIhDj2OuS7Sss7
 g0YbCxlvToZUV0yGywDQnjIb9u7SJFINdgUV20nbLE9EBYiwIaUpm5coqgcWj+zwPui8fcOJ8KI
 hH4l1W3FxmFPskauQl4Lvq7rLNh9Jcqk7YYdUCdK3juGXhY/P79VWLRyrUF5khhq+5QCPlTdx3m
 Nn0+g76OutWtHg1mKx+Vbgi54nNLdXMwCUIE/J/uKZQxEfgRDFQw2ilDwkf2OleHAaaGPkvEbqF
 HVef3E6XMEpeFdodWwlNZrUnF4L5+SC0yQ2it2l2bbQiw31a0ptQm7k9dySljcn0RLTvWqMOecn
 +cCjtrbj/RqRoClTNJg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 26-12-17 21:45:32, Dmitry Baryshkov wrote:
> The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> which runs the sensors stack. Add its remoteproc node together with the
> SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
