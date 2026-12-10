Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916832;
	b=CFbxpb0+PWyZSjDWpWNPd7h8JV70pMExCHdJ5ptg+k5SJxgfM7qI7Emx2xLlwoRzXojD
	 A+UPBEx8WIzZwvQVAI7srQl5OE7HadCGbcxG4ZJTJeE4GJauSuRdY4Yug3CPhrFJiBxoR
	 c3+fPfXRIdMQdHc9ixirHfDCrgEwyENyIccib+SOW/g0HeNoeedKiyLfxSJJw74ie237c
	 Rt6d0Ty8RMUHAHrLZooO+XtmJGB20zkABN+UpBttj8y82OsEVpGl3S9N7AScFDHS5htEM
	 lEEomU89q5wZ1P24dmmEL5c52/1L4PyzKGDkuf7oIl3O3ynbphE2KqzPoQEXAEoIQhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=;
	b=o1uS+3oGgjuYXW/qriwW4ZQV05Wi/FhLJdSUfhC2rcNvEZ0XZQF8Achw2VO2BSh8PTnM
	 suoPgrpbsovav8gm5crCbJds06yxoIPJ3UBnebh4NCayHqg2QDwxIn8FgfYznIqyVlzdQ
	 N2jyt/nlcHz6UY2ngCrJZeXN08G+Qw1D5s90tJrmqVP9vpz6eerQP7q/tW5lJXIl9Uif3
	 T/3vPvMbyRowV5u0bn56o+Bnbnr9/Es4KSxApnJO5ZOQXPhCGUIo/3fB9TQ8NTC02qfkj
	 c1MTMtJgePv8Iyh159EGVHWpEQ9KW9qsjAyzvPTp+LQp533fIguXXYL46meNEnEJvlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="fdzG/fYq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KRsO+6/A";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A756606A338
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A756606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fdzG/fYq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KRsO+6/A
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACmkOW3900564
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=; b=fdzG/fYqxXCJZwnv
	tZpo1EzPgR8OlsB9eNt4eSYilDsk0E+BzT6PPC84dq8fGodDkTCOekPpR2ckWzAF
	eCmHuBdyf24PXHe+bgpQVz1n2JLCyDjhYn5JahP4EkDQP9gksF6af8SA1ca4hoUm
	QmlW1uPtyVdmhqtRTTZGU+YrefmwegB3HuS9nom97xo/vk8MN7+ZS93KtKIOspiu
	4Hlczi/SAMPN53zOKvwcynb6c8QqwWVK28S8z+qyTkidXvOAfO5sDQbXjOVfNpln
	PaOToTZ6GOfcbtIs5/wh/L64oJVMX3rPSxig71TDV2NW0nKrvqlAFZVhBmQpZhrg
	/KZYdw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjhvys-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:33:51 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01662579cso179502e0c.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916831; x=1797521631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=;
        b=KRsO+6/AdSX4fdipDhhbP6SK30FU/YQ4Rg2H/EzGpIBjFdbrMRMzRsY6SNVjg5YITL
         EzfFXHQphOSSFHyo1HF7Vx2rwMwIAFNTvlcqC7ejfI1k7t7xJY9zq0SVbNfPvbv8H8v8
         k8ngl+RsYqyAYbD+Q6B7GQkc3ymZ2MfgwMdFfvtQtm3GLNBH+2sGLBnnkf6K50ulpcCp
         hzSmSrLTdT8nHNFIBIDpMIecJQezSuqREviFQZ8+fhZ6Z114HGSz+qwfFHkazz4GA8ak
         12BoaAZog2O8hR/YrbNGTGd/SV+Sc0PQbKQQDF4+vcqbfHKqpbbeTYpRtcunvdU4sWZE
         VYew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916831; x=1797521631;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3vjUl458Ul1hgf30+YDyqKN6aOb2o2IDP7tYHNNb3k=;
        b=Gn5gt0CKh+14zSx/8hxQcT9JW64jY55CZnYipVSW+pz7mEGZBH9vpDH3RVaho/Dv+0
         /2wzHs2iymso56k0BM/bQQQhNMPEBI+XZA0LePowuM5j54chFPitkASQRL6KqHuvWABc
         GWhJBLfFykB72/GC/KsBQgqn1uiFkeMYHnUxGgI9iRuFR1fF48z+JPdAvYQYGEvCNrVP
         R2J7biJuD5RLvjNAEh/f4l1CIaMVocISkpcfzov6QjcbBtmEOvr8XU14bS2KzhuUIfDU
         LTxDLRi+663lSouRAT5+aOgtsoRvP6Fbm5rsjZ4tJJLOlaCL5RUDRy5GX3I/+D0/IC2U
         Cntw==
X-Gm-Message-State: AB4q+uEykh6rfR/yCucyGWAsQr48OM13e3ZY6YJCQnxMqB6fVO20dTpO
	T0rO8YnuGdKN3AO1NEm+DXPoTsYSkjUqYg25TYuTI7MD5Jk/gt+b/fRfHXH10mkkKGSj/3lB0NM
	vMVzhoOaTAeNHMMoMMyyMbuFFNFrG98m+ynAolh38aaVZge3hSkNP6uhcxrvzw3Sj45Co
X-Gm-Gg: AZFdTZdTi+jE731TAFdZUWnGd8wXaKAqbXBxKE7gbCxfpVCbQ+BvFpGRWlcxtLuLjx3
	0oK3kziNF1JpwU+ckUIOz9OyljdAuQqRmt7hnWldPBdvjS0OJJJU0ixUBKaY7p2+iVfc4hAwiGx
	iAYuub+MZr96kh+cCArWufvhrdmGyUVu7Gcnmvz/c2e4uxxtSFDqBfdQFySsDQjgjSgeCfS/lyS
	564jCZgbMTwEQb0ChMk2Dx55ns/0ZSjoFA3xpMyrsfcjzO4/92qCH1vi4A1mZrZmYu5lGh6/dq0
	dKEW3Zxki4by4JB0N0KdZyvxuBU4Rm7lxe+29SgTafKeCqJbnfwQ5/1Vpa+gnWYQxGUmma7CW6e
	7UW+qSv3K5RhT1ZlYBRwdoHYcjFMw/ZmExpq7fHb+sQviKs7LycjQepdKaT/cWfV/8NTmsH4=
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f0531de186mr3709666e0c.2.1796916830810;
        Thu, 10 Dec 2026 07:33:50 -0800 (PST)
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f0531de186mr3709625e0c.2.1796916830359;
        Thu, 10 Dec 2026 07:33:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c114f5sm202849766b.52.2026.12.10.07.33.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:33:48 -0800 (PST)
Message-ID: <019bf528-4bca-4c75-908e-770d93f421d6@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:33:46 +0100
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
Subject: Re: [PATCH v3 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroksm@mail.ru>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
 <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Kwv2b2vp58k0QWoKSE-T-mZ9vEdbOiE5
X-Proofpoint-ORIG-GUID: Kwv2b2vp58k0QWoKSE-T-mZ9vEdbOiE5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX2ZbT+TPCE2JQ
 Jv/1GZFMKARg96tVaNp8fPdBQIjTaIMW40AGux+4szeJAS+HbUTtJHR5QsyHylRusbOjj9Cddpr
 UgVbxG0vtmXHR5xpjCt12cmXz6QrpFE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX337bpReaYB22
 zkAnlJgpI5uTT3rAilzDChvEPsU3ugF1GvGOmLyybMLBUvB4BwlyNPBBygRKLQVSUTadZX+p1dd
 WT4fkXpH0YQi8xjWcZ0X4mhR7jzmV3ZL9yyfptEcamPHhl9s3PPi5y4bHogXN07Gg1v8jhPmMV4
 rrRQE0TJerxsf/+yUtGrWnyfo9T23rqHG7RRs3Qeur/MUPPatbQ2pnp5dHL8uT2wBwGptERvd1h
 TgVr/vnktbggVYtbvCVHKqLspA/qyAI518N18YbL9pTWF/DjXn+fyvzPtCXpo6baBLjXZI03yT9
 G4r6KeYw3lRI/TP98KJZAA7sDJjeQ/Trq+CFrBc4gmkRnIB6olUTAEnGxkgd/x3UJc6obBFyqF1
 RO4N8Fv3kd2br4f96uONp7RyV0YEWIaJS3rFqaf0Ab4nvo7zzDsBEWsxQPCKIjk03f+rnae/Fom
 UQUu8ko++xY4yjXXCxg==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1ac65f cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=RgBw9RmQAAAA:8 a=5IUgFBPvlo_uhesPDpUA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

On 12/9/26 11:07 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Mark SC7180 as non-secure so user can run arbitrary programs in
> non-secure contexts on it.

Have you tested that to work?

Konrad
