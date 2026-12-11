Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000274;
	b=3JpqwmT4VsILbGvIaUSAREilo6iZYUlsmT2IwqSQnrR1GB0GZ1LPvskEuXtQSZLY9YwI
	 /5VzdU2Ds2Jk87YVupZYgSekIMfLazDON1UdnBHo2kA+ykOGfo+ahpjIHBsKxNi9apTZG
	 vBU/VBodARRh/xyhjd/CpghJ6m8jLj3VEOKnnuMfDM93CdWuyU8y60qNm4xpyykw9I/aC
	 4JooCeT3v82h2St3HjTrZBLJt+D++l5HfbwewsRDYmhJxzHpCFLfpwhZddULNAGMnuuh7
	 V8UUiDItuf3xnEnvtGnG8CfmQFg9ODyepNisjjfu0cvNlD/r2GfkZg4osNpEwZLWALg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q/jpkDCM/yzrZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=;
	b=PgzfGkyAgi6GyKq8pE3f/aOfV+ZnQjfxCatXcP5gKR+p8BUXADD9qvHw1MtFFnaNhjvV
	 HrZZ2406Vnh7TMvgydMtPJKMT2Vyn5GN/BZd07+3P7Rnv5tG3jsN1FabiNfyMywcDzarm
	 RKF6kxbDKsIuCiTwIlAjrr8Ht+AbIrN915VAMsssr0BwEIaQ3BQMON3VjHCzcUz4AUO9i
	 mvAGuYzyRPYHolCpPDNqGaai7V5TX6sLd7T0OQPtky/Ba4DCtsjyAsKzF5zhyJfZl4sRp
	 yLCjCsbHRnAjFXoa81B8os2GQV34mwkdLfVwkWzyINFaoawQRCLM7QDctyuZPD8riRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fsNx+m+Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y76DcJOB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F8F606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fsNx+m+Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y76DcJOB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pQHc3882592
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:44:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=q/jpkDCM/yz
	rZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=; b=fsNx+m+YllDcByYBk5xE8q78bQX
	7xK1ZOdDemwLeOYquN388ML65XiAH545TABhFHzrinNlfEleSV36PYiuq45zsYRj
	eNd7/rReygmDd2AOlmrlR/ww0M1bBZhS5JDu54HawxX9oniVOwLItHtnR8FYKZ7I
	otfYdsKGGP3c5E2lgP/uRA4gtOImgWCv7gQpWBCcp7AXJ/HzEsvaaVCpa/Aw+AYr
	pjLZh/KGq0pdMA0i9GH/uXr7TuS3E+M4uAATzT3WOFuwOQDuUa7DW7mUDC0sdt8/
	9L86Tm7z3xLq89KMNtdGxgQSfG5TUbL2i+DmaKb+SFNeoUtPdzuqrUZyAtA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1qx0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:44:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f9631cso15731205ad.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000273; x=1797605073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/jpkDCM/yzrZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=;
        b=Y76DcJOBMVWZiAhlpjfNGeOYqOyVIFliIX/IfiEAU2Iv6x9uti0jqF0aTDqj8x7JWT
         MiV8Knp7Iju8ynshUm7JOqeu7isMfo83vt68OuN+E+uXmXR4GSnzazrIX8tHF2S7NsT6
         t+RGRm2qSE0WIth637T56rLd9UMEzJXNqHgoXVfkfMi4S/LXTUd3c1mp7ZykvMlnJH09
         TNOTzhpbWkBFv1U2e3lRv5NTLrhHHw573xsqy+SfIXTUJxWrjNBuN6B6BwtsAtPeglyk
         kKV5PmVH/cTFg+SiHLA8R3lvxNREvRpkJDkFIlsrhhkoEwj6AfiyFOIfMhAI9YGkeLJE
         5acQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000273; x=1797605073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/jpkDCM/yzrZyllZ8Q6zr3IU+bvl3aw3pj/l0DU11w=;
        b=gbVuQoIBXIr8Apyu4ltHpsQWHKuLJSAWUHIs3OfxmJztTWlBrvDb5yixAPNPvjxauY
         3agFozgM/4I4+sL33fw0Gd1pbpyuw+Ox/bk8Nq6evmHfgkR9FCW14zmJQheD5KwktuMH
         YYoeW9gk5F51uRRUV2IVLySSFwwGDXa1WFNYeI7YwHu2jOZZEwVBIVkCqkyo36xTzLii
         nkH6hOPgoB+f4dE+cniyLAHJ7xU5HqgcI5baa6WjxQylyQREurHDWS8uSB+a7wHGbdIH
         JckTBxU9SqMW7cfmo/R/bfHxp7Zm5ucUsMfnRV1wy1J918DrF0hhUJIYt54tuOESDFob
         61AA==
X-Gm-Message-State: AB4q+uEVelKS6mgegMorhZPSw4VRdoaKQt0DUXCV0fo7yayrKDYia2wX
	Dp5D4bg3JrvWjlkwie8zC0UHNJflyOQlVTl8hqd5LyAcgsa40ZmEvBNIa/Es0PDlXBqIRYwBSj6
	HlpzzDvldoBopCkxeh+g84f3zbwl2SXaclZN9p4sgUcSPArCQ++NWimtXyqIh+HW35l8V
X-Gm-Gg: AZFdTZfV+OWBcjVU9oDdAacvUyC+FUX7Zf45X49dUlvFJQ/Ad/sSFGolDoWLZXkAjIQ
	5gFNy4TBozkOVS50JMug6ARKv4GRwyBXNIejbyDO5Ru3kLE7B5RJ8JQTx6IMrJ5j4TQHEKNZcmS
	KBr98YIs6eeUZmWQezEYrKWx9blZXxYJzPcFvZpJtkZT0hVMb9Wr736Znw+dKaKI+MTdc5s2vvF
	OyY+HqAgpajwzcruskhWajEc7MAHW3B+WV9cUH3aAkNnvsIVZMOmcgLfFQRWKfrdeH5b8LhrKqq
	1aHJA6lYgIJzNt9xSfg0AtC6QAQKs1PZc4y+Xnhbf/XMj8Dk2lilMCLrVdY5VcIl/j1UaUrvV6E
	NhTce8aJjVaAaoVWZAV7IMLI+sdpFN0cflWyz8uBI5Z1I0kJzfdjdHdfJUGU0gP4Uz2JU8HnGfy
	cndLn4OB2ThCXwkXVyHXMp5Dg+h8gh0beHXvP9lQIO+2AmRQ5SjCxXa+w=
X-Received: by 2002:a17:903:18e:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f47ba0da36mr31615185ad.56.1797000272749;
        Fri, 11 Dec 2026 06:44:32 -0800 (PST)
X-Received: by 2002:a17:903:18e:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f47ba0da36mr31614915ad.56.1797000272155;
        Fri, 11 Dec 2026 06:44:32 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a9524sm19905865ad.56.2026.12.11.06.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:44:31 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: qcom: geni-se-qup: Add compatible for Seca SoC
Date: Fri, 11 Dec 2026 20:14:25 +0530
Message-ID: <20261211144425.1253079-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6e09e1ce0d9250af78da72e464b7f99f942e1d7d.1795517657.git.yadu.mg@oss.qualcomm.com>
References: <6e09e1ce0d9250af78da72e464b7f99f942e1d7d.1795517657.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: hH9Pjq5iZ_cIpR8b0B4nwKmXwsOaAXlP
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c0c51 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=AkbIz93ZNI26Vmb_9L8A:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX5fsIT8Z8ILWT
 s3LS8FxOIs5TfQ8WvchDITFkYyLpDkC+MtABJjs7ZWFKc0f7fp2BYcYRFIqhO/4STv69Tb9X4mq
 2XbUoQh9GL78dVyOgSeAszB9DTkLUn6aES7X3E6/fhS50KIuq3+4iRg/IHkT+mT3Ir7XZ+5IhyA
 VyAzDEXRLNYdcLdYvyyQKCoINZvjLRJUVxKIbaYoOpzDzs3Ltf84alu6HPCimdDcfHEAQrE3G5/
 sDWxOnplFoEZfderVTb7feqAUHfMdgmLzOSOtYtc1GhB11oelrNuDyElAgVruO2ZYSoC/TnDMvx
 8FwZeuq3kT2J3Z/wFqA0yQnlW6W0kobOedVtk892BV3Oj8Qfv/L1BqiYwpBXLaz4IG3sqc0rtJs
 ADrhmguvhkPL/QOYEdC5nuuL1yfXgl8/SCPVLdARNzyJzxJS41woMGrvXO2MZ8o5PupPsnXKkEG
 +r1WoQiOLVAcxELHYTw==
X-Proofpoint-ORIG-GUID: hH9Pjq5iZ_cIpR8b0B4nwKmXwsOaAXlP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfXxGG3gvxJo5aj
 +H+hpqL5Ao9EInmnH3YdMkJcdRM/T5FyvfU+2wJdS5RaxsvJBE9yH7v1n/ReiXI5n2Yj6eGoD/g
 LgusdBXgSXgpyh91KO3bVJmgux/n7dM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110058

Superseded by v3, please drop this one:
https://lore.kernel.org/r/cover.1796846406.git.yadu.mg@oss.qualcomm.com

Yadu
