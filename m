Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735559;
	b=FF3ufhsvkpAvFf6KCvu2UpXnOp/pYsX2moLXDL7dhpNyMaUA2+bg8bATDV1XSrWYQdEo
	 JzYfA4Iafgh8mO8SydaVqGThyKFrMwB/4LaYrOwsEfOw8/sbbgVFipOMZAF+ExkCIiehv
	 2qvOtZl5FnXKhpSOyVCL5mSXrSX5tSB0khOJJSHZZaBvTOBNQfAKURR81b0dNpzmgneC2
	 S8wFRyc4rmsHkzIAxFBUiURJDGNZd8T7YKnE6+Q4YzInpXH2RjnoOkN4UpOG4hodTwcut
	 ZzAVnk08zMV0HE0oAp7XclCO4Cho22pSGxTyELRKMh7onH7ADG4EEO83pHmZ4zzYjWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735559;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2M5aNr9JQg+Jbo293JpJ0ZGJxHNsNQUAZZKLc5iheK4=;
	b=zeKsrm5ndfJJwsMgiz8Nbcf+UH8xb3YjRrWWa8+iV2vJTLOOwQQpVm4ldd52wDFG5dWv
	 kWk9h4vMC6MrYTlcTf3jm4zgaTB+d5IxOM3ggsXJ9G1VfD6yEtgwDYvr2SBSbwAyRGcbF
	 y1vkT1l1o8mBCwOHEgnVjYUw4YfRIzLGrn8QfoIsnl5z+FGsiQXj2q0xwoWbN1s6fwj9L
	 ThlQpnbvVdgbmikRC9DSG+pq70HDw46jr3eqqJOSjNpTUi/XIHBD1I44Hv7iPS8b3HAh3
	 01CiJh5Z2wqF0IOT35Z7E5Gmx2BBG7h6y6UrbJFvrA4XNzJ0PkbYw2GmBq6Eggw/+IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Yn/MfNvo";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JEDG8yNV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4DC606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 13:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E4DC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yn/MfNvo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JEDG8yNV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DB57O2434449
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 13:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2M5aNr9JQg+Jbo293JpJ0ZGJ
	xHNsNQUAZZKLc5iheK4=; b=Yn/MfNvonrWNFP2dMM4kJgkorBAyjHhruQbQ3hTp
	9GLAN9bvZV0n5cGJHUUBTi82hlHN0Ykq5U1Fdi6nyI/Fd4M6BTC2sDuWJPihJnW1
	tnAPS3vHCCRsYakewWqGHwYVoKzaj9S1JkOjwm5NAxG45ScfLIZrAiawX+k7ctD7
	iWFLLbZstukodzI98L2Z258FstBgy12l6c74XEj0fXZPzAcR31dvmorxNDv9+JWN
	dLQxtimSFh/fpVRiLLYtbmP3qz3GjS8Ep/lxVPoObmPXCS74yL6CVwKsmTCEcvGr
	ZDNeGlYFm7/sYa5CRGa6Lz1SxregtpfAR1XH8lJfTzbFQw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3es1qu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 13:12:37 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f2fafeaso506119685a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 05:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735557; x=1797340357; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2M5aNr9JQg+Jbo293JpJ0ZGJxHNsNQUAZZKLc5iheK4=;
        b=JEDG8yNVqjF7vZFMZb4IPG4Gp3GOaGo+d65MxQcXTyOZqcBJzHUqN9RNSxcSRhE78V
         ybm2sPd2CgIWEQhA6kgKMW4YFjXqd5Xi66p9ecqn2Pm3Dw5ykOtzXLjd4svUFJFx/lO6
         feLcpvZfGJDyCkN4zBnlT7Ln2SigDU8IaEuOOm9syvfaGwVLqfU27UGqW24XSVp+NYRW
         OcUeEzPkqjm1C7f8WLIAxYeIahD71T+uIAOuXJBLPrmji0dI4ZrbNiqMw+XfW4A8PdYp
         zH3uBAp3icZY1WF1NWGl7oiMoE7iDihG3sRgA9XQTp87LPmVSe4Q7LJDtN4kse/o8Sb5
         cyPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735557; x=1797340357;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2M5aNr9JQg+Jbo293JpJ0ZGJxHNsNQUAZZKLc5iheK4=;
        b=tSZUNwz07+qgG1AIPk7YrCkvtNYqBaqeSKnhIXttVFkL6E50qMMwZ6cJcWqCJj5krt
         VVax3ylELQ3isph39Zbbyg7rK6L2l+xf/KiuQB74CHJaa5jPqtSkFdZn/nyptbkMxg7X
         c5LDXcIKuxpm3btRzqQK4oMilR6cjhZDuVAokUisKR7Tj/QCWNsbtbwXoGhJ3wuMWtu5
         11pce9cSVrbgonZ86/GJ0h5AkQiB+/9XoO0j7HNLalZ+tgElxbin4/x60pFBT41YL9I6
         UQ3+Ns6jpGZvsGCPOUInusVTVUf10RqObKTuV+INhMXfuz3uewVfKS2+FWb3hJA0tNpO
         vJCA==
X-Forwarded-Encrypted: i=1; AL+hErFe4FW+sdhAzmXvrEHhZm1PTGZSPkcrVxXLI5auQn+lISpbpD+6AZdZc455yUzsHiJLHxspe0IZ58bs9lRY@vger.kernel.org
X-Gm-Message-State: APuU4Z/bfTr3SeAfHMZjKj29sdLQIsCKQkt4X2JjGiHarhwI2/9yaacX
	HnG4m3dXZDzWqT1AAlg6Q8GGbbiVqR6bRdLSuJ6/tn1ekTxmVnihp8o1nO2KfyLwOK7Q/w50bKz
	W3cDm+B6JRE9p/i635pIZ3lx93rEEf+hGiyy4bRDAypucBRpHoycxc8H+oUyMxvobmySq
X-Gm-Gg: AZFdTZfnPgu94khmrkZ51sM12SjCZEC40aDN8GPETeZsU81s78sxyXIUqs14YFiet3P
	sTq9Jfyf5xB2SEOb9ZIWcER3EkTRSAwvz2vBAj3ZxOzyG0hCgYV1qELI5Blhi32rME83BbZZ884
	Fob8IHlDp7y6AITY3nnI/EnPu+78mxxbELQzLJuuq7hIj6xs7d5etlxUu1dFbQOoxdEteQ8njNA
	4FBElhVR/nnXxh3cEu2FrErQnHpB8yevrsuJcwWRxoBu6lsQgnk1BYyw5MfDEakVR5cY+xNNyv8
	PxjK2IYKh2eOfwScxNsGldyZhTDYPaDtG31sbWFcIvwhWcNSJ2tH6vCwQLkiylYSYRVTQDp8Yhd
	bddZRsAW0CtRT3d7nYs8rVaaHH24y85hAqw7Q5Pucv90HILJ0u2va2CzmRiGA
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id af79cd13be357-94a8279b6a6mr2124766085a.24.1796735557138;
        Tue, 08 Dec 2026 05:12:37 -0800 (PST)
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id af79cd13be357-94a8279b6a6mr2124757485a.24.1796735556107;
        Tue, 08 Dec 2026 05:12:36 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe0f76sm3718746a12.18.2026.12.08.05.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:12:35 -0800 (PST)
Date: Tue, 8 Dec 2026 15:12:33 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org,
        Joonhoe Kim <26rote@gmail.com>
Subject: Re: [PATCH v5 08/11] arm64: dts: qcom: kaanapali: Add the second DSI
 controller and PHY
Message-ID: <v72bzr54wi5eyzzb3mombhgubepwkr4mg3xamqbagvra4yzpw6@y5yoxkspgk2c>
References: <20261128-molokai-soc-v5-0-144801dfad7f@yahoo.com>
 <20261128-molokai-soc-v5-8-144801dfad7f@yahoo.com>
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
In-Reply-To: <20261128-molokai-soc-v5-8-144801dfad7f@yahoo.com>
X-Proofpoint-GUID: S_1X6ZYs-LInwNqStQ9NF-Kxt-FcU2b4
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b180246 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=CjxXgO3LAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=mT8GlbVYyMX8hUwtCVsA:9
 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX/cGk/p7lZRxF
 zYFeLiMsamco3lq0dLF7yLrrnrPEFPGm/8Bxc2Suu3g31NFf4n6xxE1CQVHePCkqKj4DgiXAgwo
 lCFe2qG09q0Mp3yWe6pbSL9aclGpmZc=
X-Proofpoint-ORIG-GUID: S_1X6ZYs-LInwNqStQ9NF-Kxt-FcU2b4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX9OrVJlypTW6l
 4JcilpdOLUkMYv5dlaHUS5P7wug+6mp2jB3Zf1vzo3cOGZhEZ4IAKZWQsr/00LKSUYVF4oLmMYO
 +7DWjNNiXJZ4XD0/J+AygPtzLcgMbR3CYC4OX5HxoyaU+lVp/NoiWoO/ux+S0AV5HL6WgCorU14
 aYWdB9GM0K30TijJM67Zn6SF9BrXjU6Kq9nm8DK+bxdAKmf4kB2xS5lgU9lsvj1//59vDw1Fxx3
 IRJql+7k5bsYxir75C77qM/ayQQE6KdnfHGPaY8KdGmQ5ksl61UzPEwRv2b8T1mA8FgsbJA/MVB
 oB4BQNdNf0ZL3XcK97+tvg1Xc8wiPJzFBKf7erxy5OWN3X2SL+hJdj/U0dB1/+DbK4kW7RZyXc1
 yk1Y91zpqruxpveogRYiaJmx5BpeP9a7q1fnWtT2+l8X6opm4tFReREbTw54181pZlxnMvMbh4j
 e1pAzu4UNj9Ploa7hLQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045

On 26-11-28 00:09:28, Venkat Yadlapati wrote:
> Kaanapali has two DSI controllers. Describe DSI1 and its PHY next to
> DSI0, connect it to the INTF2 output of the display processor and feed
> the PHY's byte and pixel clocks to the display clock controller.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
