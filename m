Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117483;
	b=jXpcX1l2IsJGDXUpRhhRKTvaq2+MphEpkyLKptommQOOF8IG6lLUVcnlPQ4VP0zdRtym
	 EmI5abETFFDsqxQnEcqs9tUf880WLv/lWHLWSt5t4A08QECHcyRoUtE6neBIm8N7B97FE
	 Z+xyl4wEvEjxxzC3PvLyq8lhDiqK2GOA3zMiavvCzAkpsp+ojemkzOZDhUAoXBs9F/jZM
	 n6lDQNIxZspacx//qq4i9CCX/kLjwxBQ9XWpCdhlJgW3hEY9RjnOOAVxpC51ImdWSa0qY
	 d4uQXhVtt/X9z1E6vvIRSlBJviunhpUKuN+j09wqXyvz7zi8WSj579KWZD7I2Vq/b9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=;
	b=OESwUT3q6SzDxUbDnCRIRXNBEQ3aB9I5E/OlgdIiHenu+nM8fZKPQhdiI70ftf8EU6LN
	 +V0WzmPbRl/I+LUEVtudEz4qLbjjQMJGEnF8N2yzN4yFAMck2tDon0mpBaFZxqkiUhR1m
	 6KAdm0X53MeBF/5RMRrSoT79eC+T/jfeyGMcdHjLT8TCLQ1ZfDk9gqxFn1gPk0W8S7AJL
	 IuJZfroQbP9n3PK7BCstnOMXIC+9PKYYuMjfQW7NAwcTPFjPsR7GxGZZKrUCsAYFhVTyj
	 EHL887n/BAzJy6GRRWmSxSw6kEIqR+hE+nN0ZLlxkWP0XubGwYziRjqaaG6K8th0Y0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oGBfljWo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tg8sD9aO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C8D606A329
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7C8D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oGBfljWo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tg8sD9aO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaEv33859350
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=; b=oGBfljWojLC2ScO5
	JSF5mFUJtDV1S2DuYwnXkLZ8q+oftCHCGt71Mi4m8DB5eI0VKvFDzkWbuuUuytpp
	fNimjyti2Dxyl9X8ag0UYdsEO918bGrzooKOrngJ2/ICTO4JZTwIatkGxp9J6X0z
	ytHEmPEK2g9tyAmN32821cjKoRvDMIpc4HEpvXadDKp2RLtKDFVmnxcZr99kMkco
	isYMvfy1gj8hTL6O/16s+cvO5GZ3L9gy/sU7R/w3TdJw64wzjGC/PjJVUo616jur
	qx+Ks0XM0KkZsJ2YEgxYM+EWsPIWNjqBiAsV1S24uU6i0C5m7tkHLyCX2Z0KbWFw
	gMVTZA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9kfm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:01 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53639e47be2so40144101cf.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117481; x=1797722281; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=;
        b=Tg8sD9aOWlKOfoeuAymeHReZO2mXPcZMQXhY9LE6zJn2L3MPuLorplGa6VAGimplTc
         mbBqm+kK+jQ9vfd1yTa2P6BppbQX7lpJ2RnfJCGRxnwcyo3x+2uTXIZdXmUU6P+eD5GX
         uFy9iwXn40YqvPoI+QiJ41DH7OcJMrhCktRft1qYuhNSaUk3mQWOXi1IydALsllFIZKt
         57msG8mCPu4OU4c2kXQkoc+vfstBg9i7/7pIEU2IAZbDxrYBNndt4kJtrnBsE46V/6aq
         lFgXThdr9OnTCYD9f/lqMK0khOH1BPNVAuLOyGEf/kOrmWy9bWe4wPqfUBB5hIGTB4W8
         6xyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117481; x=1797722281;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE/wckYu8hvO1RT1l1TDMy9Yp/cm3tBe0/oADyoMI8k=;
        b=YE0/avEeciy1BmMrCF7Xdivf9fX5TLNsIMyYK1LWIS6gIL4AmXpqiTuG/LumpoE+YT
         5cPFfXcWqrYKIo1pWYE7gx6y0GWXhvTibL9B4H7G7STNlOa5IokklvqtjWN33UYuCST5
         bGiI6S6MCayPRaAuHrWhSl0afZmgXaumuTfZNMGRIujFArpe0yA5o3BZgCoBnQEKhb32
         GpCYll9IjUMt556rsfWJh9kCITuDBbm7XKXCYbj1UwM+DZ5Z+nGTNFNNbVaUnBzithwq
         iwuPkHYrM+FfwrIP9/SkjsjN06MH7DDYhDYP9uI2PosOISZCPy+Onpz3e1va5sjlCxG7
         kG3w==
X-Forwarded-Encrypted: i=1; AL+hErFWODHl6FXEDzHnBVgm5JQHmyuAF6T4n14EaRUv6BSIXbcinOay8rRn9vodev4XAcoSN1xrPLX8pY4aRLbQ@vger.kernel.org
X-Gm-Message-State: APuU4Z98iubs0CNPJzDWJuS62PKQkk85C4qJuVViexc77qWl2GsFPb1x
	flEguENYVPI24CIic3xKzGL0AGIS29byLYuRkDu5PhdRg+FB8e+0F733M2cfXnr9C/6QdMQkBak
	phwGYoQ9oO0VI+3bAXrzhhYwBnHS6OBDGr02EG+uh70OGufv80yn418lRThQ+Gczb9q1I
X-Gm-Gg: AZFdTZcgSPiA6dJ6Ek0mhdqQVK3KGkX4p70LFXQc4pFzdHE/6OZKzrgtvtaQwPYA7BS
	FgEZkOPCRSQr8PPPLkMm1N7irUUirwnl02whzKxX6nqYdNORhg2/JEl45Vnx3h7X6Bu2PnKD8Fy
	keN2WVdvwhloNclaiV8KNC/R5e98SRiwWCpu9jDDXmseVDdY91gMl/p55yliiBReb4HH7F1qMCp
	gynjO4vVWmz/LOVfmp17lmlc9XdRh6O+MZMCtCsUKmBfu4P4PAMc141LUH5Ct/MyWYCnt44jMKC
	Z5zxXu7+tEY+mnDHLJatunCLk42eK1o1foqiOvMviSm1OTWL5JUH+JjAN2trBeuXgABImOh7oFz
	c59nplslDFdsskIOwqStrIBzcOTnSkQMJJDgNHdY7jPTVYyy023jfhAEJi7knt4jdlmh8xPvTgM
	Z8n2tcvq7oiHXku02ftee/o5TXx192xnwLzSDpuosToNYAqO6odihJsgnN6y/s5Q==
X-Received: by 2002:a05:622a:64f:b0:535:70b5:806 with SMTP id d75a77b69052e-55eab5d171amr39639141cf.62.1797117481412;
        Sat, 12 Dec 2026 15:18:01 -0800 (PST)
X-Received: by 2002:a05:622a:64f:b0:535:70b5:806 with SMTP id d75a77b69052e-55eab5d171amr39638811cf.62.1797117481046;
        Sat, 12 Dec 2026 15:18:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH] dt-bindings: display/msm: qcom,sa8775p-mdss: Remove bouncing Mahadevan
Date: Sun, 13 Dec 2026 01:17:34 +0200
Message-ID: <179711279329.3092400.9643971607529594842.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261110130255.134252-2-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261110130255.134252-2-krzysztof.kozlowski@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXyPaVrJghkMOv
 SQTpEN0/Dy8wBuQARgzUZrdsS5OmbLhbTHIbqkclGgv3BTgy+vI6IlryjGwmpFNjiDe4lcnoF0R
 7XzwDMQ/hkXDLUlKXVjn3DCuptFfWga8hQurT5StXBiXSmmp/uM5J3KVxjHxk7BIlvpIHzsxQeW
 fLv760aTzaSDhM/yInteyEiRwqdAQesja1aKlNr0Y8q7ds+YjoAqAFm9SV6oF82LeMZ8c5h8p+G
 TmW6601kncEsM/EkNjF3ZVTB9pFkZpCq6omEpWn2kCaP1WosWPTvqwIfGhKVAE099X+O8xs1Ob7
 K56e8czbu2uH9urpPIgRRTuvmiOc0vzAEaj6GMzxDmn4MuTeflFU2s9u+6SF9YyPeKZc9B94qbl
 0F9OYLP/LXSAaulPdIvdBwkntG3tp4/tu389UiOD5G3v3+K7jnxHCcxxfxdD1+VohYpfsFkTuKk
 ylekAvjuoPcYGEXxuGA==
X-Proofpoint-ORIG-GUID: 2LhNaI12IOgRnNwXR4dn0juImKP1f3yi
X-Proofpoint-GUID: 2LhNaI12IOgRnNwXR4dn0juImKP1f3yi
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dd629 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=e5mUnYsNAAAA:8
 a=bW1_1zE_pmlXNi5yVFYA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXxx9OFVT0Q8qm
 n7mskKTxy0MB8fLZXaCDgYZyDHBuT46lnLf6tvmNZIscpoCPQqXmQB9TtXmdPkKMwNb7pjw7a1j
 duPJAtW8GI6xFUA4/OndO5xjAih5aw8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 10 Nov 2026 14:02:56 +0100, Krzysztof Kozlowski wrote:
> Emails to Mahadevan bounce permanently (error 550), so change the
> maintainer to DRM MSM maintainers (Dmitry Baryshkov and Rob Clark).

Applied to msm-next, thanks!

[1/1] dt-bindings: display/msm: qcom,sa8775p-mdss: Remove bouncing Mahadevan
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2cec38f5382a

Best regards,
-- 
With best wishes
Dmitry


