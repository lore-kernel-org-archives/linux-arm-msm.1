Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334913;
	b=dwCu+HSpzwgP8iUR+ZCtRRdApKFwMSea/LmxVa+0zGlgupb+3ALgvrMwPsShen1ueVDy
	 T+MpXqM6oKeBa4CUfItPpldBbNzrg6FLoJ3eKdMYENGHPz2AoaZsbo/os5EvrJD73MBiS
	 FXZzajV3GWoj0nteGLI3JJ/EkiSrlYfE2+jaEznFctWYenRUdZUn3l6cmbq1NLN6lrNPu
	 X/XYYY51UIDa7wAnBObOg3kTIpNwyQ1zBmxDG2gWP+QQIaVLy099rm57dKmCpGp30tlu8
	 rwL2UaMtXqE03YZ0Gu+2nkvDgTPzs4wkQZhDJMmIl//jRLNrl6aaNKewr6JfFpj5XWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HSvUep7S697O2MqgOcXF/akpmB/WnHYF6ZjjL6+C8IY=;
	b=J5J8Qu10dmArMhsNX6aq9mKBGFDYeXWXYRdI4TyxK6aT0lv7x/06f4qg4x87FF7IoUSc
	 MRh+74apLomgPvfCekYoc+duBXbYCztey86XvEC4gdVbaCt3ZOcXhMUO1akvwWLwrGcWo
	 nt+Wn2L4OLUm6myyidc9WrXop9xpu1dyHo4FvAh11cjRlIfhh4ym0NnO6WNQnQr+IOo5N
	 4KAoaGWYVP7VYJnL1zjj1QdSFZ4zvHvYf6uv76dcwoyQRdTG23bXSCKd3AapKm/r7SKJ1
	 wIIy/HLpc8dI9TMzkQu9so7+g7KBJP4NToD8FxlFWJcbrGADE6iWyl1mYeGLHw8Y2UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IItccnuC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eqRP4g/P";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE75D606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE75D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IItccnuC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eqRP4g/P
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAPdxM144823
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:41:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HSvUep7S697O2MqgOcXF/akp
	mB/WnHYF6ZjjL6+C8IY=; b=IItccnuCUe/UHjO9mlTbiLjXGDVsQao+LtQIwbsY
	gVzCvpCijYb4QkmBf8jzq+fKW9b2LHKXz8/a/hUUrcE/LrQqMXnffMm1nMm89WxZ
	CzHPDMMlt7KbEDvdClQL4xmvwBRmaUNLbCXBW4S1fKKcqfF792xflG5/576frlZm
	qtuPj8lueHguROTY2uRvsW1TpaPFjdoHw3IQF+5Qvp2hkPyoIlNqqJjq6CfaBtbx
	PbEz/am1gP1OtZyni9z9LrP5XO6t80BwCbRFsR/vuCYTqzCEA2Rcn5VIbQHz4jyl
	l4chjjRFbCpwz0VabTMYUY9VNW2kEztEoPPqqMo/duqb1g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhnye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:41:51 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso8879041cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334911; x=1797939711; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HSvUep7S697O2MqgOcXF/akpmB/WnHYF6ZjjL6+C8IY=;
        b=eqRP4g/P3ASDlaTKK2J1DI/tP24LTnvF8SEH64Lcywx2tZIJjV3857vZoyUruo/nQY
         SkhE7op8N3G5lYuxa825S2mFtmPsjRM9DQumnLOZ1EYdzMDD0Z2OoIYCU1ZHLJpUbpDK
         WtdHtrjktQM7I8fDx3Cvt4Hfra/MqkJ33uvlE9/2YbG/JhmipRdDX1CNJ01EGpm31qG5
         fsv4hq1/hAMEMveOnTLkIv8ZID5XZ+iQuh4onQuETRX6CZgofarb3AU4V8+68Dzmt0Es
         AaFbRYOXbOnYPEJ/2sLegNvz/5WLQ72PwetyBg5YDodHGxl7DGlgZaNk4zA3wT5dA8oC
         ZFPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334911; x=1797939711;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HSvUep7S697O2MqgOcXF/akpmB/WnHYF6ZjjL6+C8IY=;
        b=RFr2x8Ec78+Xn8P8XIau+yjYL2uAmw6hhY10JQPQVLNHTY2u+AjWB39cLwLC8pP2/L
         mLxsiGuaiffVSndZ3+vFfAvclpv/SH85FKZgWy6pWMVSF61tU/Txfs6Jn7kji1NX3RL2
         Sry6SEljzNnMqtrH/0++X1SC2KnvDVbQ6brdS0Z5VGI+J9lU+MyUWfbR/4lhzmFgzm2H
         N/bwCPwg7kHdWPnaEoAPhraCNfM15EmDLPBDxIsaqi45RTZm1OJNnXWRul1Ehe5KqByN
         OLMHElZ/StuukHdsk/6mZGmsZV8ibIUtI3v1DOzLpeYLpPb7OCUz4Q5CkljhiTap+AcV
         PL+A==
X-Forwarded-Encrypted: i=1; AL+hErGdJnwqkm3Gm47VpYYaWASNC/zNzUXzNhAb1xSQSEtFlv6RtR2dgRrLpElaZ2nax0AQ+rE0Y59NS2m7xSE4@vger.kernel.org
X-Gm-Message-State: AB4q+uGsgQqgkVuUjL1Jh5gprjoxNSSFJjTZGBIU9MWtdgpwsJfq1dDJ
	SNpPnBzmSCc6HLIy3U1MzjdQOah7CR5hcJhU9um5l5ZMIZef2XirSRYrs48OuYShKRfDHCi+Np4
	9UZcbOFNz2Igbg5FOFdtm+tf+0xG22E4v6jwj2YkKMPsb08M4Rh9pGbbda4HHg371t4b+
X-Gm-Gg: AZFdTZdtnh0kgB9shNgJD9VrFA8vJLc8BXbsfcsORFQGTuxbr0XoIK1lo416dplHSv0
	P93QWqLlBwOhM90IagZutON/cDHqenw81EKAOem/c7jQ0ZG8XMwFGW14B5MK4oytugn0t7/Wx4A
	2TBansGJcgbfGCu5z5cUcvqERWrOPldITBb4LzcITCMWBmDszs/yYFvmA0Ymzg6K13a0LN86yH/
	N7xCZ4a6Mk5IF3hEbMbxLmfLAnMpOt2T2SloyrvBZUQ6yZCygnH/KTne25lxwOTOMxQRKIhSnmK
	437EmWkIBIckdY8xl6KBrWEP3URVYJPHx8sxWEmNz3KnS91Nn/TGPQp2LgLpVIL5TLzsy42yiKV
	1Fh63kdAq47ORXeyYCnic/wZ8kME/qAsDyQSwZ9WFbfsDheltr+qtjRcUNTlA3IH0spaIPYev
X-Received: by 2002:a05:622a:1213:b0:536:723f:5de7 with SMTP id d75a77b69052e-5602fdfd691mr35909431cf.4.1797334911218;
        Tue, 15 Dec 2026 03:41:51 -0800 (PST)
X-Received: by 2002:a05:622a:1213:b0:536:723f:5de7 with SMTP id d75a77b69052e-5602fdfd691mr35908991cf.4.1797334910564;
        Tue, 15 Dec 2026 03:41:50 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc687bsm2873750f8f.33.2026.12.15.03.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:41:49 -0800 (PST)
Date: Tue, 15 Dec 2026 13:41:47 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jie Zhang <jie.zhang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: mahua: Extend GPU SKUs
Message-ID: <l3ig7ylw6wswudajg56ay24ifqyicakqnlytdiynm4opr3j6u5@pti7x6n7h5s3>
References: <20261214-kalambo-gpu-v1-0-9a526e4d34fc@oss.qualcomm.com>
 <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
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
In-Reply-To: <20261214-kalambo-gpu-v1-3-9a526e4d34fc@oss.qualcomm.com>
X-Proofpoint-GUID: oKAxZvSkllMAHYmXAjF8LH8JwqXFOzhd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfXwEFGLSe4y3o0
 dbEMDkR0hMwIQ9Hbg0ppZMBJFcnRPX+70seW+X0+AjKJGowyem99Mr+viBEFL/cJ9HOgzjxo8xv
 bR8fw5VAox2iPSABZwWzNzaJEiqVKwXtxYWAoIeCwnsfNVotC270o9//f3jg+9sBOQOMBU4hZCC
 TwT9AMbCC3YQBgmykg8y6yNqAFVH+/V6Dn4FJnZkjF32WWwTFSpKnUD3XwL58nUgbt8d5TZwKch
 xIQEPE8WtgVZrB+WyAb+/S5ke3PqwtDhs8WjpKOEMY2u7oY6LY1KbL1phq6aU9TVsTqIiOYSWfW
 uVnklnFCJK2nT6yrJP/bKAIWuJfo4nQdDfiX2vHovFg/QjBH9KBybZ8TvTJQvYbGPt7ohmfzY1J
 ncyK0gL4G4zi5IgZaWb9+1nQM6f37VF6tArfyAJa17c5+69GUFlA5Ay00zDupm0qUwiq3+RAWgu
 H4mFYBfnrEMVDxU/Y0w==
X-Proofpoint-ORIG-GUID: oKAxZvSkllMAHYmXAjF8LH8JwqXFOzhd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfXxevhCD7BxKmu
 s0ziaRq1c7JIDseCecRb4XgZ59FBSPA+VK9PnPpp2ZTVNVIZnGEcbXz5YAnXRONbFnsAuFlp1Yh
 d2zBHTjk7vKZb5u5JKNC7QVONJmTqEI=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b21277f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=3FShi0wLK-2EbuRtxGcA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150046

On 26-12-14 20:07:23, Akhil P Oommen wrote:
> From: Jie Zhang <jie.zhang@oss.qualcomm.com>
> 
> Extend GPU OPP table of Mahua with additional SKUs to support Kalambo
> variants.
> 
> Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
