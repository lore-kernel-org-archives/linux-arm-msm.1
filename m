Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024877;
	b=4zNDlK+rbX4wTe2KgqcfQfFdYmVH2WXCPAT3aH5hLIoRzCrljM5GFr13K0OMBfF5qHlC
	 Ze6DM7c2NuaFP/RS+zUmQbIaKmJKMZINipbKZNSPfFgDiEXSvqHO8PRvVVikvvjytMknb
	 hwNTQ4ZnRgZtwSVbIkI3KzhzpZPDZTUy3sqCXLOM6YSCnk/MlmxZzooQG7fyDnQJYgb7Q
	 sj4PPK91j0vUOUCQaygra7If+88UbqObc+ydopeK7K8L8r7IAaYz649Npu/wLPNhZvRtJ
	 zH8Gvnj+psAm3RrU5hJI+PM3N2WY6V29vd5SmCKybT78tQtQkn2l7onUJWEHBn8RrNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024877;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0UQ5EnTUIswNRt3d2zJGMDBDIrubFGEkdhL+kBIQoaM=;
	b=1rqdWdUJokhoGazyAiYDefLMkfJbn7HMCa/Bgp+z5lP5xUfxfQdvQZYpSkV7+5rXIq9/
	 WB9+QweW002eagck08nv+xptBMkF4g4V5rv26AUjiTbEYpqgAmOQap9iiVCHhl8/4dMub
	 lLKZn+QL9qh2d6ySR4/eR6ta+cMUKbLNEa+KhaBF5POQWlZUdwIzW47Iu52YH3LtoGz5e
	 02u5SyzMPzmPlc8UVf0qGOM2nNwklOLb7/hg2B4NOQlIZV9Lr6LeDClI77YQ3jE6YpPvz
	 j17UaLSfIuVeoZpRmAcaIhbOReAoGJ8h06PdKCIgRb7n2kqWk/FXYdEAn7HwALTKVPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loL8Xjkb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0fHMhmo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B23606A699
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B23606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loL8Xjkb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K0fHMhmo
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pIW31020685
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:21:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=0UQ5EnTUIsw
	NRt3d2zJGMDBDIrubFGEkdhL+kBIQoaM=; b=loL8Xjkbbhx/MdcH3kEKJOyOEX7
	d7RMeaMYdv/auqj1AjK2Y6FIjnfNJA/buXGt+cBr8R4BkrSo18vIgDuY8ehWCYHz
	FodGJdS3CRhocS4mQZU/RkyJ88JzUixSapjJj44BNybBgrihRfisEFok3UmShWPW
	0oS+YyRg6smAvv2qKoBvxTSJRO0qg+HqqBlB0F08PPOMnw2u/KrUyVZvzjnE0WKH
	qxcoNmiJ5BbVd/oobQ7gsqAJX5EM4rnWop23YjlKJ6DO5UxlzyxTfXVyiBVfTdwX
	Chns5roqvLxV8PSIViggjUKsFkLshB0V6vkUbU366JRX9X2sA2bzmjcwABg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1s1us-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:21:15 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f59742e5d1so17123805ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798024875; x=1798629675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0UQ5EnTUIswNRt3d2zJGMDBDIrubFGEkdhL+kBIQoaM=;
        b=K0fHMhmod6XT3zsD2RTNJs3bOveGNNiRScxWNcIyhxyNHXDy/WE4fYu9yLjv2PR17d
         Pw0dNOZAbYoDdej05gE0E4FCK6dV7k9uDgmuy5u/+cLZtYcLf0Gpv5eEcyGjz8hZKEpW
         C3BFLF8PTYdLlfWXfZWRZE+Iy1nT8cXivzNlS7K6CJvpkACl5b91A1pK2suKcnqC8Yij
         pToWW/Cj8GMCruKiQpuEqp+Ih7PlLcVVlrXIER1LzcbtiTdoRqkhm5vUJXS7UCsGGGOZ
         Jgf8DzsHJCaXfjbU36kTkeP8grpYM20/HlgcACIBAUh9Q/sMVOIAMOsqe3Lep4M0qhW8
         +vBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024875; x=1798629675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0UQ5EnTUIswNRt3d2zJGMDBDIrubFGEkdhL+kBIQoaM=;
        b=UGZ500tSEJNDfn7THmcHCNLq5OSmjOwGlzCAbtN+h1ZQHAqRUtLN/SzJvuXP1CzUJN
         u8XfJIfXLeJK9b7ARujQxaWAJjl0qevmFfpn+BXxLZKYC1093juzP59XyrOSiPC50As6
         TMTeRERVayjktw8EhmIZHuiIhCLGDdFlqTJB/fNWtW97PtWhMRsrTWM9qpTXWQu92cpO
         VcdTdgCSkRtbIgH7DW68SNjp9ZHdFL9YTc5dPh/b0cjw2lwFL+Xbju7oovanWgKZPDYb
         S/HYGUZ5isu30hrJxH4x+7iqRucH1mlGIqr4DyYKoJq1ySRWz2QMIaUqbBlsYZYKRMYY
         xfbA==
X-Forwarded-Encrypted: i=1; AL+hErHqTVBAYBs696dyiCFbKhCwajVdEnpW7iHoYHWFJVfIKN8eesi+QStLpwBu/iRAG6Uqb+hd6aLkj19kldYi@vger.kernel.org
X-Gm-Message-State: AB4q+uECbbXu74fkhCKWmMmX7AvSGt0vvrbUb92hNBBGQilMqNuNugSI
	3zTa1zebB0H7BhRZsphlxgfrjrzhsDe/WFcEu/FKlJOZpwaNfLTCqUBWkOlLOQuyYctYNL95Ws3
	iIk/xNxDy/UFfwNs1HrIMJlahPoy5C8ue9dTK32f4jV6A2Sudq+bbbYaRHAyiirEqNLPDA9VS4z
	B+
X-Gm-Gg: AZFdTZd0b8xhpR3GQ6l9Fs1jxu9bQpurmrKJhhCVvz7BeBCoh+ExAczKVWXZPr0TbE2
	fdA3nAdS7XBDxaoFVpiaHEhCHqqMoJzI/p7UhdxQqd9ZBGinLq0QXnWs88XQlf+YRKZEIsG/KJk
	CYsuvHMt6IzpNf5SF8qsbZomOFE9RXdMuiv/71Ruh0xObXvF4isdzWABY8CiaYMd98H1obCdxyC
	9IFc4F7hvk8xZk1SBNhDmhTI+U2VtzryvuCzp8TdRQ+b0EnlNqCZkL1q5O/e53WKiuEaM8vvohU
	tZIQKj8cDjlcFhsujAJSS8+gQOHrWM90WEaohFEZeGywTLLWysP2gP8tR738J4umY8y4dS2sOUN
	vlPwtTwiJHYNqRWoaOj625iAWyP2kYTuko/Vs4zLkgeUEJ6Wo/bEpQV24zFJDIY9a8b8nDhI5vU
	6MsruDJD8cISrDgEuHK9CzcA==
X-Received: by 2002:a17:902:e74f:b0:2f7:130b:3e20 with SMTP id d9443c01a7336-2f77228e462mr50894655ad.13.1798024874960;
        Wed, 23 Dec 2026 03:21:14 -0800 (PST)
X-Received: by 2002:a17:902:e74f:b0:2f7:130b:3e20 with SMTP id d9443c01a7336-2f77228e462mr50894385ad.13.1798024874454;
        Wed, 23 Dec 2026 03:21:14 -0800 (PST)
Received: from hu-rrevdeka-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm14242845ad.71.2026.12.23.03.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:21:14 -0800 (PST)
From: Ruchira Revdekar <ruchira.revdekar@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com
Cc: krzk@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        avaneesh.dwivedi@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: qcom: Add Talos Lyra EVK board
Date: Wed, 23 Dec 2026 16:51:08 +0530
Message-ID: <20261223112108.3594719-1-ruchira.revdekar@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <8534b8e7-b367-44dd-b995-79a5950a9bd1@oss.qualcomm.com>
References: <20261125-talos-lyra-evk-v2-v4-0-73d768714a5a@oss.qualcomm.com> <179560833166.84329.10422429006005959147.b4-reply@b4> <8534b8e7-b367-44dd-b995-79a5950a9bd1@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: HxLmgMuaqc9WexEzpH3clj34ZdTRFkyM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MyBTYWx0ZWRfX5oTbENiHdFiw
 vlYF2mMx4KcfBbWThRlpSHKA72oliIb+1YZnZtqQbS7piB64TfO+QU/G6xFy4GJXwtiML0a5zIG
 WP4lUEukrTq9d4SjGta7BcvItDGheTg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MyBTYWx0ZWRfX42KNekNDhZdn
 qZ5p6lLHWswIM6Mix5ObqGkXYhPvdadIo12jr6bQPN/VknZnUAzec94xWSKtYJA8Nd94EljA6GQ
 6FoIsVuuh/r0h7A6LjP3+olkwWX+oyPWznXVIFFDcehYxiH0c4l/Lh/HTJdzzY8QAMq9NGjOkH8
 WwMBBEaXnyDWKES4ru9uLd7reCZ7+psNgp/v0GPP/LjiQ9+5GUTy/3SQVJ11MFiH7QDyJSNc332
 V/bCHpKovkJSWozkR40WzGas/kdWrTFRNTSkmNU/0NFZJsT+lpSA77impwqsOxtaUVjg0BCnU9K
 vMi/53BZGbZuH8TGwG5s6xKeKxnUd9ha4yrDGOfS733uNiTfZA/Y8dDe9WKF6e8xBBg5UEYHMa4
 Ltlx5mOCa8eWv+kQ6V1/1Jp/BLQxS8dRm60Op/OCgYu0135wN2gdR5bqUUoenxgBQoc/feM2qgW
 mqzbuUsK9tND8n827dA==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2baeab cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=Ma6D5AZRJPGj8rCtYogA:9
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: HxLmgMuaqc9WexEzpH3clj34ZdTRFkyM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230043

Hi Konrad, Krzysztof,

Thank you for the review.

The commit message incorrectly cites "same QCS615/SM6150 SoC" as the
reason for grouping qcom,talos-lyra-evk under the existing talos-evk block.
The actual rationale, from Bjorn's v1 review, is that there is no value in
the carrier board claiming compatibility with the SoM. The commit message
will be corrected in v5.

Regards,
Ruchira
