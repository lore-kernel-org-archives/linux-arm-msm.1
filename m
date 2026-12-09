Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826951;
	b=AaGVkCL7+kYl3DC1Daw5Hv0GHj0XL0aENRKiLklfy6vhmdU+A6m7r3L0Bt+LJ7o8/mPJ
	 R3dilD6mzUZvuKJhJrPiXy97X1PCQvP4N+dBIgFfjG3aijcFnFHpdo1E+XokFyztBVgJW
	 cWhonvUHSSUIz0eHs1wbOP/EyNfsWeDJXJWINfL3tHmOgzraS5V0Ib8yivdnWkiUyHP+q
	 /r/slCt9uAhk/hhi3qc47z9oRE5zdEBoqlSrJx7fxtPij1i6X4cGyK3lhf3hbPXJW3ceS
	 ny0EpVKX6WP0LgN4OPy4m+mZT9vxw69S63BRXDuZFqMN6J0BDtpg0592H84RNydnT0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826951;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8QydH5N4giwe6lwEYBwPB+ti7fY6UdQ3J7585OfUGhU=;
	b=Ns2bn+DHEjga61XJsF5c+o+d2X2TYv08RBuOPAnKJClDHkkSo8lk6Hhl3QKdBslYQMhh
	 9DrTBDpO0bgsE1HGfgjJTm7uo9owqw0U3QVp3DQS7QyXP0rZTBHe7YzE+hQMLNM8/WzLX
	 q2hO0JkMrw21uGe9S28GWzKMvp3cn9MvICNqx3JkGMZc6ZVkylOo+1JNFhAot6FM2nZN4
	 3CG34wXajRW9UmkqcZVpXgFyowO7yjBn16F5jZUfSKpy4aZn89dsnG6dSUIBBSwQ2raxB
	 ODsioi5hrZyGEyZ5j6vQTBY6ih9yI4C1eOiJviNu9EXT4saSInZvwo80DJhbkUfRpXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OXQDambz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBvRoC5w;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EEE606A339
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26EEE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OXQDambz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBvRoC5w
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmI83088611
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:35:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8QydH5N4giwe6lwEYBwPB+ti7fY6UdQ3J7585OfUGhU=; b=OXQDambzoCNrulQP
	UWC8UWpwEnmWbq2X6whZo6+Qx8vFuexrsdZAkaPY6VSLil8whROz+EW3KXGmbKBE
	ORQVgexBWLmDWx67FqBxHqcnYAKE3Pd6oB2S4BSfYCTa6ReF5rv7JqqAvZj4KI7S
	ypB9q73R3YFE2wLwsYtsAeWT6ry8BXlxPSO2vMigdqwjWG1BobVNawgXVmCSopdL
	z6aalDg7Idgekms9XgZ6o36YSCCL1a9LNsjQe1Hjf50yOCjedqTdy+6dUb8N7kyB
	VVvgdKOUmBMXyOv88Lz/DuU40+QzqHQRe9ofOjNN0IqnfS2wbhP1YhPXAbr8GKm/
	IJ3W9A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t1tj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:35:49 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e411381aeso18416471cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826949; x=1797431749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8QydH5N4giwe6lwEYBwPB+ti7fY6UdQ3J7585OfUGhU=;
        b=kBvRoC5wcWFULcqnSjcbnhmfKkw5eOTPoVD/11Lj1ZIs57Ayl783Iewz0Ohvc+Y+a7
         T5J+j38S4QMNX1hDskoeBp/Ar5EuVcIAgweE2QGthtWDwFkaNckhs8ORSqMDgIA62oGO
         hWr6fvW4hJUHklo5F+9eu7CQDuqvULTcKKFh8FUxvBVze3QiU2CUei/U/h+ihaG98EmI
         B3xWGlaoKH0SWB+VmBLRs7Pwfj2GgPz29wA/3kcfXHKboqCiMs/pFUeH6Yb94/BB8icR
         M5bNx/tgjB2UINpAZIOiRieIUxa4+zAn+fSLdAkDtDA9TArL5LuTNxKyaWrlXqiiTzRl
         3G2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826949; x=1797431749;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8QydH5N4giwe6lwEYBwPB+ti7fY6UdQ3J7585OfUGhU=;
        b=g6CqH9lOtWgSqnYglOWdS1i/N1PTGxsEHCkZT9/fxyIG1avRIe8BTS9k0JISCgHrK3
         lj0TOErWmPf8dtwVDtocNao86Y7gEC77sB75jZiK5QFjpCPrlv8ZF2E/m6K8jTvBuhgX
         irWOXPagLC94Qellmr6Y/Z1yombjROp+4P8TsMcUd+EmG5KGaLhiSXb8PA2lnBy+5HFH
         MOeFDtTnWpzyOoOWOdt0iguH35N+Gpg0vp8z8EzgPLj3UTA15XJaJvpczWSYBkVYPTp8
         suDv/o/luSRbKApUHiz7IE1tAUOtJ3/r8rlPwnFR5qS7EsvcMtrsDkbJkpeJURK6PMEY
         0ZHQ==
X-Forwarded-Encrypted: i=1; AL+hErHwE/FtPcEcjpxtR4m3mmusjgLUTDxy5ffCmNXKRO2p5Bo7GtSVBFVwFBvQChfWoePguzMEbiuiIjK0bAYf@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZELfyeWs5HmnQ7YQWHKUxn2KhrPoaopk7wc45mFqts49okzJz
	QeBsqG78c0z17AFm00NGmdwnqfLwKSq3QNiOiq0CTHu+/ORzl/EuNESFSfysC4LPOeMD7kBSjaK
	GI0laGb8kgHx2XCievCvSh0CVJko4zzQPfbNJgUp0/QR7n4hNakEvMEdz6Lt0RsDIRP3j
X-Gm-Gg: AZFdTZdfELOe0tGTTB0hZlyctA7bs0noFF0s1tGK+3zZ1KCoBkcqOJyzPI8CTK5JQMo
	YNDP5QUoOHKYT+LuIT+EdDTfq0HXi1Bp78oMgwXhtwn+4qSIoh6G0wQZ626kRFGswU8J6/Y4am5
	9nLVSUk60dl8qEpyjox7hpUWnWL38ns6AdWtFWfyw58rB73YfEVuRHaKOmOGbIdlHcxr1XCyu7Z
	0i0ScjYFoppstb7w5/1fs0yGbUs42m76wujCyJCRA+GWz/AdVPj7t4xE/YK3hkyDH/ZmLaD1qSH
	zkQm9T8fJvPlM5lclZ4xjptUmbZyZBDcr6fBRvj0fLUD1Q4yn4A4v6mkeQQiAr3MOoXY6j3pA/b
	rGdP/shGWfJd8nbZN7aZWFXz33ZdFKqstIvxpX45Lbo6110mcMnpNl8rXrm8DeP6ZQNsZk8KFNA
	IN5+QlxmqfNqQWwB1n9Mk+K6TEmAsWDPxUNRcUgBd5WkAehK2ThS8nxBKlaq3Ahg==
X-Received: by 2002:a05:622a:608f:b0:533:4346:57fe with SMTP id d75a77b69052e-55e7da78502mr36190291cf.58.1796826949182;
        Wed, 09 Dec 2026 06:35:49 -0800 (PST)
X-Received: by 2002:a05:622a:608f:b0:533:4346:57fe with SMTP id d75a77b69052e-55e7da78502mr36189321cf.58.1796826948552;
        Wed, 09 Dec 2026 06:35:48 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d99986sm41933965e9.7.2026.12.09.06.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:35:47 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 0/8] pinctrl: qcom: Add gp_mn pin function for X1E80100, Hawi, Maili and Eliza
Date: Wed,  9 Dec 2026 15:35:45 +0100
Message-ID: <179682694214.66298.6194380425609299660.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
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
X-Proofpoint-GUID: yD06aAktNcWypf85fLH_UWPbETwLdWtC
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196745 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=swNb32-jX_6jeETteQoA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXwAfwEhvEIxNW
 +ctovXUwpq7oh3mRjgqwx8ZyQ6SywPmuPFx/2C+wFHpLRJtlN+NxQS3nZ8Cj6dGKdhNURWtbZ+1
 XT6HLtXElwKQkihToeOObgSbhwp9Js4=
X-Proofpoint-ORIG-GUID: yD06aAktNcWypf85fLH_UWPbETwLdWtC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX8QYgUnoogLIp
 w7Sf6iTOw8tOHogrfYLWFeNLibo6j3+skCJ9Qt6X8qWf2Ub0/79Nj4FfjuTzxHfxM/lXQm+rpEt
 ZXeV4tCHZGqSKbOJdUVDlFxATrazvPMbUoMObWqAVMr9zaTzEiDpWbEC2a+d8B8ZFdrQH7UBkiS
 YFFsziIk/8qIdyjKYs23i9SJX8ZHpGv1xrXc5xqbn/DKfI/jOgOsjZejvoQKrTt6uIbC05CC0MQ
 r9roWt84tg3fmS4rJ/C1hWSJZkeibcFyzoptM7alnRoAvnWXXExYreKg5jqpnbTqBCQzh8WiNEv
 g5kyhehA73Tymvt3SINDIiFU4wGGr61B8jczAY/LpqcOe3xOuHkKMYH/Yt3FA9NkZrwAyAeQeu0
 Sivm2+s9S8r5o8UR3XWQdg+3ZHGiPKdMpWO0SMGvLlNDULhLP38fYiTN6/BGD8oOk8OAstf9YK6
 0PNeh0x/SMnthBnIYsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090054


On Tue, 01 Dec 2026 22:53:20 +0530, Taniya Das wrote:
> The TLMM on these Qualcomm SoCs can route the GP M/N clock generator
> output to a GPIO through one of the pin's alternate mux functions. The
> function was not described, so the clock output could not be muxed out
> from device tree.
> 
> Add the gp_mn mux function to the TLMM driver and to the binding's list
> of valid functions for each SoC:
> 
> [...]

Applied, thanks!

[1/8] dt-bindings: pinctrl: qcom: x1e80100: Add gp_mn function
      https://git.kernel.org/brgl/c/f204a049641d5ab9745b0f799e7a899a3229da05
[2/8] pinctrl: qcom: x1e80100: Add gp_mn pin function
      https://git.kernel.org/brgl/c/1d767cfaf4d7364ff4722c6c258cd87372ca4b64
[3/8] dt-bindings: pinctrl: qcom: hawi: Add gp_mn function
      https://git.kernel.org/brgl/c/7613c5a65749e9bf5a457fab6980f9b92a8e5181
[4/8] pinctrl: qcom: hawi: Add gp_mn pin function
      https://git.kernel.org/brgl/c/619caf79a831b165da30540a931880cee207925f
[5/8] dt-bindings: pinctrl: qcom: maili: Add gp_mn function
      https://git.kernel.org/brgl/c/2ad76128d68711d440003ffd1d0c903d2801d593
[6/8] pinctrl: qcom: maili: Add gp_mn pin function
      https://git.kernel.org/brgl/c/5d01d6f62d4787df695fa5390faab71060c95abc
[7/8] dt-bindings: pinctrl: qcom: eliza: Add gp_mn function
      https://git.kernel.org/brgl/c/acef0a52396ac361c32a5805157f297ddd9b690c
[8/8] pinctrl: qcom: eliza: Add gp_mn pin function
      https://git.kernel.org/brgl/c/222b28864db59ec3fd50a090c665e6200b675ad6

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
