Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900124;
	b=L4bReiALEN2mgIKudG0zQdRW/S8mTOytwp4Schbjo462dD+kaXOAg8wDbTnF4vOT4or/
	 PiJLMmfybF632sYR16OigOBey6sd70xeKvi0Co5bDet2KhA+uZJ7aTaJejivb/UsHBJmt
	 rwW+wSOXlunc7sWqxa6Jsiv0klhAyDY07rayZQYc9KBYjG1VbkYG1aVnXDTquuNjkUM85
	 41CZJOoiOJ3RI/plA4Q/vBqm033v9ZTyJpfancW1m1UjS7X13VRa3Jd//4X6JGi3qVswv
	 YdUs+hy4N7A/0nJZtERxEMj/9FCXriqnysZeKp0NOPuOCiJy6mxsUHyEkAyCsC/NxvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pmm0so2ejWWU2o3kQniSaSrmTzg5kaALUKaBKl+EpnM=;
	b=hUJktKk6DImsVpRx3aKbq8A0PTtCrP6WSi5NoxlRlc7aSUstTRWdNg0lD4k8nV/vdMyq
	 pT/MBJB1PXZ9oXlN7/jM6tSB0gifRfIG7P7nNeJCtEpGrq+2MeU0gorbR6z4+vNh908NI
	 WuzdWboNKbg188I4IuBsYj8kTmYaE2N/W+YYBFLp50lBhv0tvJuwz3TOXdweWaxDgPqFR
	 HQnxYrNxUXxAY22q5byOuzVRA7Tc6oFk/Db3MFc/icUW97b6DlPV1HX0rM/0UOabHt4JS
	 KumXv7FvIZPByNndK6kSGgN4lW5X/Orh7v6evnLZs0lQ3Vg+6FLYBAGobpTrlUOBpdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QhG2JQWQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuwbnQth;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6DD606A330
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6DD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QhG2JQWQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuwbnQth
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6t4UL2749157
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:55:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pmm0so2ejWWU2o3kQniSaSrm
	Tzg5kaALUKaBKl+EpnM=; b=QhG2JQWQRusUFFK5LoSLQhNF1zZ1eU5ryH7xm4t6
	oIFc5Kfmf+oontxa/A/yLMm9M64IiW5BHRIgHVdo6q7+xCYgiTarPemDwgKoLlq6
	4vuJQ5IqhJRxiHnyY35oJ8Qr92C6Mn+5IHtfXFdhqi4cmWZqK8LBJxvn7xj4xv/W
	QjoNP5mc5KGBGhbrXlHkjsQQcR7VZV0qxw0zcpaLJLxVZ9aflEc6iWmG5I+Unw87
	r6YMOUU7VD+CrXW34PWwoLVon5yQKctrhHJIquRHBrFo2G9AAF3k59LPXNuydehB
	U8lqEQooCLAEzt9LdqcT9X3Topz3W031/+9jNFr66UmDyA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbu2p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:55:23 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d32f54d21so9789721cf.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900122; x=1797504922; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pmm0so2ejWWU2o3kQniSaSrmTzg5kaALUKaBKl+EpnM=;
        b=AuwbnQthdlI1TQStnUkwOTFpaaGjn2f8LJi51lOedvYXFPBXSeJqafj5T30gWo9fYR
         fWPwkOXQhzOTebyYnG+hxSJ6CYu/Rry68SFkjghgzDpmo7U9152QY/sIeMANveic5SAJ
         WhcBIK7TJJX9u2BM4PMtYg/y+3fvv7wmVMiJoTaaJLK4XCz9hgARf2mgWDJSavjVbTZy
         sNcM9CRBwCMHHhf397Xu3Iw4swYNnTzz0pQhdIHgdWouv92a0j2ScAPgLuAUAC2+Dp5r
         th3ThU3gPLC1iL45ra5tKn7QT3AlqgpOzeBwVLPA9PII3+oJIugkAzSxBboABNCZtuAI
         VLLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900122; x=1797504922;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pmm0so2ejWWU2o3kQniSaSrmTzg5kaALUKaBKl+EpnM=;
        b=y2H4Pg4d9nSyzgf+a/P2f8rweKS+Pr2FS5yDcFmE2IgJ2QEl+F0bK74RABoUPWqp6G
         eTP+EqGtqCG2+w+yDSdZM5+cNIzicO9mYRqbyX/NBaiaOmkvTMWypUUixfMigclfcIzi
         CK59bcCNI9kDJlpsdafXalesB8v37X/NwdJmTLznPkVbdnJNZM/QNirsqp4UhBP7X07G
         584eSLkH/1LME6RRxIjYBMtN9vG+HUDPxfFe0KLeRlvinkehYJikbr9VfWvccYDOEzAi
         vogUQYNSXg0X/CGoU3dV9pZ1Y/gfIgTzx1NGXShXVEji3WfK+7j7enj2/ZtnyMjnoORF
         BbIg==
X-Forwarded-Encrypted: i=1; AL+hErEXKI1Z/bGBSTLVmwD0IYFN3F5m3hLoaRE+r6lWxJVn0CPzyUEXQ0+wdK/v+uAJEmpynP5kxRitqf3t5XHe@vger.kernel.org
X-Gm-Message-State: APuU4Z8snfO/GgJCbZSoVeQpFy8XYGGlsKvxn4wMzvCBRdxjozM5itF3
	BKfW+zNHsZFVrzQgUb1KUqRMSoIfPr9jsG1LyJ9yniy9xvqYa6VRDkpkzb6ukKfXJePuvYI+8HB
	dQTPLq0y8jlIWn5RPrN6rmYSOQS3+TptKIUvWZUNLcdcLCjDV7PCq5/uyZolbDDvOFmea
X-Gm-Gg: AZFdTZc0N7L2etOaZLu9uCD9OA19nXU+OKN8j9vgHIII6qXBaLWisMg1GG3rS9ZZfQD
	YTC5WdcASrFvTO+Z+8R6TIE/c+/jiweAh2unWZw5YacZI3Vrs2Uh4ydjTtCWep8CZreE1sH5o/q
	ou1ZY0p22FWl1sVrpR67+SCIS86iwc/kiFzLTzVcoEcdwnMbi+/AV0DW6g+qTrua0/LZQyVn8Vn
	uatFflMyQCNl+wy6YJ/EaEcFG0q14cf9lXjOioTtpwie6GsX9Q/9bniqhpoI0/oAMPHMXTCh4Zu
	A9fkJGOovTGOBLTcEqmMnG6LhCrdj4nL9x49pgZfOvfaplJVhpbCe06mNCcOI5RoZW+n7jY00jD
	rkphT1H2PMED8/g4l21o6zkzyTLqq0+iibWiwKEcT+rJs6rDjs1r93FtxvBRztKE=
X-Received: by 2002:a05:622a:301:b0:55b:f621:e7ce with SMTP id d75a77b69052e-55e7da3b915mr81779071cf.25.1796900122209;
        Thu, 10 Dec 2026 02:55:22 -0800 (PST)
X-Received: by 2002:a05:622a:301:b0:55b:f621:e7ce with SMTP id d75a77b69052e-55e7da3b915mr81778871cf.25.1796900121672;
        Thu, 10 Dec 2026 02:55:21 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19de62e7sm49977035e9.1.2026.12.10.02.55.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:55:20 -0800 (PST)
Date: Thu, 10 Dec 2026 12:55:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tobias Heider <tobias.heider@canonical.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] arm64: dts: qcom: Add Kalambo LCD variant of the HP
 EliteBook X G2q 14 AI
Message-ID: <7kldoyeygflkwu2vefzam4kufiae2gle7ecrz6edpuk3hw5vgb@z7s2mm2gttrd>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-5-6b44d2dde1a8@canonical.com>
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
In-Reply-To: <20261130-hp-elitebook-split-v1-5-6b44d2dde1a8@canonical.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX5A/S4Y2bf6qt
 I2a/B7IyQQlKbN5QHsA/W1wACsOJUrqN5UalxjRCruwe2Bf60cWiDcvxDNxo+hW5OqVoRGWwsTm
 USzUEGqg2GlRGmC4rvOBirAHoHVsK5g=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a851b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=R-frHqJ3Gu4wm2PUEFQA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-GUID: d7RixrzBSioulLyTALxwiVCPP8hgkAHI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX6EyzUTRgVbqq
 38EpPtrbSq5ml3y//e3XtbTMeDvJh9KV3nXbIX7K0luMIny4nAXVbpUCGZTL33oVngcearJ4wC4
 radXG41WCHfD1qWYdoehAv0pHLhO8HZMJvTj4A2Ed1tJ3OXHPZyVcwC1q++QsRiS34DYOS6b5og
 QaPITexVlnKpyzEfq+Ei0HmRIJZralDDuIGxxck2CzoQkR58DODLjbWE3+d+UQFR+eoFIYuWKZF
 etTTu/ERbTQbA7fk3vqImhwMVzdldHAH+pDxOKsT8t/7RD0e2SERKgdB28MXr8EDB0VZEYg1Ah/
 0asRc+6Thc0G5/XIydrd6nLfQfTGkDzllJ2oWkHZIzjrbXG9RsMFwM/3GEEMIn3g1Qx52lHWkyT
 J7OkmvzPcI0rAl5h2VEp2RCL0HwE+2eoet75ZZPL+l86KhSuwP4Txlmb6Pt7btGB3RpXHWrS/Cc
 fuCTfqtXObCyyQDpeuw==
X-Proofpoint-ORIG-GUID: d7RixrzBSioulLyTALxwiVCPP8hgkAHI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100043

On 26-11-30 19:19:14, Tobias Heider wrote:
> The HP EliteBook X G2q 14 AI is also available with a Kalambo
> (X2P42100) SoC and an LCD panel. Add a new device tree variant
> reusing the shared x2-hp-elitebook-x-g2q.dtsi.
> This model ships with a 1920x1200 eDP LCD (AUO 0x9db9).
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
