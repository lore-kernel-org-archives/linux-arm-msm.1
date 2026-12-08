Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741016;
	b=zWTlRkufoZrnFBEJOT47pozDcw7H+M6Zb6DCV+nNC9DgA69R62GGY6FERabKC6pO7gjP
	 JCR2Q3xuLgAHHtO34I+jvcXrR0f97u2PZDLNX+qAZ76Ya7yNGnAWj4udZGGvcxKvm5php
	 r59BE+bpJIMRvOFf03onuCm4ywKm5C7ZJLg2NyUxg1eRCmejnjXF6M2HY0V1FGH9lacQj
	 DrM20cAFP437dzdl/A+ss8E79PKkXXeR4eKeKantz1NiRfb2w3TrnqulhNqzLWbHsuCz0
	 OujAPU4Pb8yO1b1pg1FVNtZvaF3mugr0XkuQkCCsMcQc5YTaOADi7IVKbbc4TBHdbkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=;
	b=RgRfPgtfSfwdph6WH0rd3QOJ/vCJj82do7lujTPiyU/JPrENtumO5/glzPNdLtCYA08+
	 EL5VVCcvjGn28GEU32gelGnbjTT2rlB3+W3DxRjKOmFEZqf+gfGoAM6zngRR/zillPTDi
	 N/ekyfLkVpdREhNduJ+kQN9OEMt1uE3Q5+UPU7YHWG3w+zn6XrlNc7KAIW6licl5RxaGF
	 PQ42O1jFbb7MN0fjS7pRyVrr90GU8sbwLz3y16+Ze68Y8VdINp4X2g4EQTEupmK/6KcJA
	 8gnrA+8m3kCd7PSoMtJUDU1HGEF5GYVj2FRlnszx6zXZ2fuivnXXtsL2DY89JYU9Egg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pi5ovCFj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VCXJQdgT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A95606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 14:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pi5ovCFj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VCXJQdgT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBDpe1766293
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 14:43:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=; b=pi5ovCFjUsHQVLJ1
	lNuzuOMlV1KSN0dA2usWUkTS8Ygs+PKrJ2JVJKTTU4TYvVF5kEpmFEWQAQrJbat3
	NBegCDkz7sVRHJ2cOtYp7aplQ97rWntPt8/GWbVHrrS5p/3MvKmsp3Ix0Mr5Gcbn
	SA9q14wFPRN4/i5yqjvLWts4QPX9tvewUmZ79U93fswFoAQmR/DC9G6dwCvKM1xt
	TCX1DGV1f4tbnJvwpR7QTNuFhhsdSPW9m5QoWkSxBatrRy7Effi4Vi6IAhr0hfpi
	C49r2a5+Lg6Ww1B9qMHqXQc+3qhnEhG7+4SZ1Vpxll5+KlSJJKmJsrPj+a5N9mU2
	TfDdsQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fkb4s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 14:43:35 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5383d650f2dso384291cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 06:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796741014; x=1797345814; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=;
        b=VCXJQdgTRaKEJqcUHPZ3iqvf0aiiH9J5eQpm1ff+MoN6Gdv9B4vPBzjop+oD/jmcjc
         2F9BLJRGYb+DSVeib2LLHj7fOniCWJ6/h4/DhkfiwsC8XOQicbMCzC2/EI0+1T2OxLbW
         KMapr2lRrpmPnk8qRI3tHG35OyZzR+F/dNdUXUpUBl/0msKYRp8aKTma8zNSNvSXygjJ
         /mggL9QfTQ8cNT/1h3IEKRSJt2gBR0ZCfFX9dD61QhnhCtVkJOxbYlM2N2e9dEXKWKna
         4e7gOc5FGOl0krgf+R7lqURiU6TYppZdrq/9kZBYvnrOIbV0ewHXAweWC1RE4/sy2t5+
         wvuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741014; x=1797345814;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=;
        b=v7hVEkVkyGh4zQIzbHLTfuTnj8gjroWHvGoMQfldKBjKAgBzACTqZ6D5xYLZ4QNzIg
         kjaV8EtXvVjfw0xXqRaEzuAaAdrdTL5+HUqjoxp3ates3h22iJZz1jEId+8DrYUIwucO
         eayTJjgiM5ePObtN+CHdvrIDboZVNR3OU1h4QdqQ0fCFQMNlXYiKq+3gDYdfqZWuFnq4
         QOdYbpA1viGE8/KoXZ/tkZSEHliXe0x6Pb/OQPzVdyZk2S+2jkTYAqAibtLrkjXsBhor
         cZUftla25EZl+E8kdXrwGX/GvWIJpcemYOT+GiRWNQtk2I4Xng17zKIr3y2vrt3+eNr1
         rYdQ==
X-Forwarded-Encrypted: i=1; AL+hErF62si4ISDxV0gaPIbYIjgV5FBGAy/NWR2HVK9fb2w/J4k2oy334Iv0XFF7cp+E5a6dMjKseiIHJ8aGfh9e@vger.kernel.org
X-Gm-Message-State: APuU4Z+B4tdeToXUi7XzOqRY9qGjWe6XPC1QMMqIfAxURfrKl9Lp9/NH
	pj4TLw5Jxo4qTBepuaXbbqO4mGJ4THJLEzqOvk53OOzT+wcItV1mv/kK2Wzeq4UEE4IiD2z3sl/
	1mSVLD8wweHp5hLw6nfa0Bl5GR6P7JLwKrz2oiKp5U6r+C8pe+z/ehTjHcUlF2fbiSH1jqK6Tk4
	Lm
X-Gm-Gg: AZFdTZf/i6HXVSSg1LxAKfA78PHio0GkoAejeEJdXF3tbbQKxzg0QdebHTekakgPQdv
	wDNY9GJqEvSM6+NsJ1M1+ZLkPHSJdx26PzZvPJY3PUq31RhwGi3WS6pLJW/xHcMpD3gCVqJ3jIs
	nzpTuTOp4fukViAdx2gK1eIADR1clzcH/yJemuO+hO+T9w2yfwJoxjBB5Sw4CfwjR5vSAeZNFHK
	PrsaRLDkPLGbxQnSAYmYKS4yUGYNB6jbdUPzGz/t1eOKgJ067QWIe/JueQTeQ1swIHh0QQKucCQ
	lGWEJ4A2LT+4gprKZjj75PuHdpX2EiwKuXy+RC8/mn7BYVJa0YnR4f3tW3kw2Cbhi+/3QDnQ+Vy
	MlHBhDODG3GSh+3bhhEDonQe3BfpnaleUarzURiCKNuT21A9b2hjmuMd3zhYnQ/W1lAMrgnKHRv
	inRbpWTxhIaYqHYj5d1pm1jmt1l7S6FAG5lCn1XdN9g2nAR/kt0BWAIxC2EwYVuQ==
X-Received: by 2002:a05:622a:1646:b0:536:575b:8dd6 with SMTP id d75a77b69052e-55e37bfdcacmr209845851cf.0.1796741014288;
        Tue, 08 Dec 2026 06:43:34 -0800 (PST)
X-Received: by 2002:a05:6122:431a:b0:5e9:731b:84f3 with SMTP id 71dfb90a1353d-5f01cfae391mr11411232e0c.12.1796740590599;
        Tue, 08 Dec 2026 06:36:30 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b07dsm30975287f8f.30.2026.12.08.06.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:36:28 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Julius Bairaktaris <julius@bairaktaris.de>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: pinctrl: qcom,ipq6018: correct the function list
Date: Tue,  8 Dec 2026 15:36:27 +0100
Message-ID: <179674058505.49565.12927739842944283045.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129175957.2591505-1-julius@bairaktaris.de>
References: <20261129175957.2591505-1-julius@bairaktaris.de>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: juW6YGPAH1ufSo5k2DY1gkUqymgdrdGe
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b181797 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RKUSohFmc1ruLMJGSaIA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MSBTYWx0ZWRfXyLQ+qYhvGuU4
 gj4RTYOI2ikA9exGEnfYAUz1C3HeZOpEXi8rWWEMdSRmWmqvTc3vheBXI2ptyH6AyQUjbsmJf/S
 267p34OxaPi2fbIQLz5JhU1y4eG4lbA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MSBTYWx0ZWRfX0SaWOhrvB2Vo
 Y19miiRuS/RDEpokHgiAgW9leI7Ezb42DoyVHtQ54/g2nN2+w2BOBh5Q0hF16u1T2PveKxxNP4X
 D4rQudIQUfP+P6dziowhmZcDOt6dNG2gBu8Bv0XtrKJYNBnB07KI+g10iKlRrq/VGCpNIKAzRp4
 MtF7AnSd6j4uPZy+Lu+hlMVFRtpBxLg88dy0t9eHTXTBS0h1fcgAZU2jPc5qgvVUZo+MAiDUUm6
 ZFjONI5L9ioXoc5BGtjeHOU7pNkZ+V8xW4a4mmZ6gaV3MN+HBljAkO+81xfqHisM5K0qJSwty62
 16teXjXugO/RMM1OoXShxsbwByrEjMp3qL06kbD5DZQWIA5YSj7J7E5RVFCBoDQaha69ymrAw4E
 j4+aO10kJx8dRei2wvzcoa84WVHk6RCkcKagAwb/JMrcAjq8acmVSxK6acC69pCyI4UYF1Jv1Ua
 Kj+/GuUdJKk+JTwEiCA==
X-Proofpoint-ORIG-GUID: juW6YGPAH1ufSo5k2DY1gkUqymgdrdGe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080051


On Sun, 29 Nov 2026 18:59:57 +0100, Julius Bairaktaris wrote:
> The function enum of the IPQ6018 TLMM does not match the functions of
> pinctrl-ipq6018.c, which have not changed since the driver was added.
> 83 of the driver's 122 functions are missing, among them mdc, mdio, the
> pwm, mac, pcie0 and audio functions and blsp3_uart to blsp5_uart, the
> eight qdss_cti_trig_* functions are spelled qdss_ctitrig_*, and 91 of
> the listed names, such as cam_mclk0 and gsm0_tx0, are not functions of
> the driver. A board that muxes its MDIO, PWM or PCIe wake pins fails
> dtbs_check although the driver accepts the node.
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: pinctrl: qcom,ipq6018: correct the function list
      https://git.kernel.org/brgl/c/fc34af9c3fe33985169ef7ee6cc46b6c2e6a5c7a

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
