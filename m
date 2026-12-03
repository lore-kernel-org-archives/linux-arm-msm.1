Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294088;
	b=WM7BW+I8zpPyza//WT7jZUZ7DMpUTTS2/NvgaD0yG3r1nWW5BfjghDFINyE7FQUdwGgu
	 BcDdy2Fjp2cZPF6+AjEQ/VTcdKZAl3I6ScTPeXyB4uUdMr7V7uAJhdy8dwoadjhXsfwNT
	 f826Wzo9hv31l++ozJSILyTEJSWDf7znBVIgXDCco+GX7ha6/8v8EqEagk3hyyz6ZrbVl
	 kqo3xR7o9uNmS7ZLfufo1SjWVtHmu2gd39QmCtCTabsowC0tZ2NpD96MlhiXXnq1Oh/6r
	 vzEiQuD/UemknHAa07RqeeHxwBbeQGCk62n59LKkGtZ2nobpbOIXJlZgwfgbSA2xoPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294088;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h6LvWbDb+lzvQ0BAnwrRaQIrCeUr8x4xNQd9tIT+M2k=;
	b=D5Orx8xEzPZfxiqm17+EtbTQicrgx29ekW5epA5CUQ+A2g0ceLYe5yDAuvukOrxC/q2g
	 zqFL9puqYwyTWKomnGtnZbz91n3ilMH7vGJNjNLmCdeS1E/McvcDa63w7vaJZ0lB28sEl
	 WHnwoXcVD90C7XdVunfsFrvm2Oe/KSZwt4WovO3td7McTSG7J1ZUO/YcD8KuvlFo2yrBg
	 maFmX1Eu4RfzKrIMJHbnm7Pf8B1nMREs93muIZu0Q2GF2PIa1acfSrH7AVS5YEVkXBnz6
	 hh1dw5fQPtaBpZAGVBpDBUtU/RofbBYPYJkQB+e6rMccIfZpwow3oCpnREBqEaZ/pPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m26dahpY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WgjkmF7Z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8573606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8573606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m26dahpY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WgjkmF7Z
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AH2xH3074277
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 10:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=h6LvWbDb+lzvQ0BAnwrRaQ
	IrCeUr8x4xNQd9tIT+M2k=; b=m26dahpYim7N3tZ1EfYMlHCNI5uzLoX5S6L+BP
	iuqjOzPZYiVQWzc0YxhiU3VTt4Igv4Hcwl+ZvIvHIG25XYI5XhEkmLmDcnMz81+a
	nMjty5M6Wq9eRgfDVg22MatORk7ayZ6oScEXt5vPiv5KSwmZj89G6fPSXnxrTBGq
	ZgZSXMRC5fyRNvD0niUgartIkgDctyQdmKND6IH1OBLOWDNrBrRJ6RFuKv5o80Jg
	B0bMBPN4l+BdPaL/YBqd/9VJv68SeaTi3qPAYAvEGTSYEyscpalxx0a/jGhfz7mi
	ZMRAQrJLnIxvOnOprNppx9miVijF6te1qMc1ZJzBxnOMSwPg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g40ygv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 10:34:47 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a75bc3ba8so62724485a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294086; x=1796898886; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h6LvWbDb+lzvQ0BAnwrRaQIrCeUr8x4xNQd9tIT+M2k=;
        b=WgjkmF7ZV49HNA8odH2sd3gSExebMVjNoHegJw9L0pLyOTfO3AHE98lvSDl157X0J5
         FFUXZwDmsy1uBByW7Z4UOQ0VPl6WmdKOAolN57ss23mLKN49Y0w2YNVJUNXwZtjkRW9l
         /Qmb7xahCeSau/PfcR5v2v98khKkacoEAPnoJVwZdmJN3ISk9RdxPEHdQrQWxVyyyovV
         WC/H3DgWf8ANh6RhJ9NcYr9Bv6HfaATCzh4uUlcfax2tO6zEsJMeqAMd8ZHvGwBHD72B
         E9cSmV6uzVHvL7ef3a/PJssBJPLzCQGk7CmqYkx9emCD31frXneGJIUsKwpiCsD4Ip6D
         ybZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294086; x=1796898886;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h6LvWbDb+lzvQ0BAnwrRaQIrCeUr8x4xNQd9tIT+M2k=;
        b=GOYR0FuE3Y/9KbPpT68GuKR0j8ORgxNDZcat0DMi7cy+/GphIvyy1yTLmp/8b6EN1b
         MrFao52Im5iv1wW/UrPznDmVL8raIgwC7MsKH4/q84K1JB/r6qhPKn7tE+HF6NjSyUYY
         EdJvArJx9v5Xv7NM3s/F3JB8Dlgj3PErirK0ZYwBkn8SvAdgPrs21wmldIj+Htt2ClQU
         U1jqTcy0VO2bKv+jYOEN27+6T/rEmY9Mfu+0bWY/6vM+j2WRr/U/O6ntmFHhtaUZL9dj
         M/efaNtcLfZc027LfTFvnUaElonZSP3glApAWeP0Lp9b86eEzgpJKN1l2P08DR6p5PDx
         M/gQ==
X-Forwarded-Encrypted: i=1; AL+hErG9rLfqLW8R+q+OkyYV8CzrxyWj2Ykl2dQjzNPdgOdSzPidnulSY/zOeC1nPN1nhxtsRlDba2eKQuCg0Z6k@vger.kernel.org
X-Gm-Message-State: APuU4Z9Sx0hteYealW2ys4/0PHkLdt1A6Tyma746Wv20wq/WbjxJZihh
	mUjAm3aTLAPK4n2uspdffibNji0Lb0RPQ7bEeZlK3FqRkfvHmrlGB2IR2lV8bYFLG4S0886/6Li
	it81ZshmTMzUsI1WzNl13At/rUX1bYqRIwNE4OUYOEZ2oCLjJYergaq9hBxtxVi1qFQuxgQrw2h
	YbR1I=
X-Gm-Gg: AZFdTZel6dDbA6+YmLKHBVWxLwclQtZYr5dycUlX/2gXPHQl0lH4/kfyGMVx30mtWnZ
	INRTE9767qzRdHsb/g9OCT/T9d3shRS14Y7d4iAgeYMNWfN3HxnGakYyt/99ukzC4qWFv2SvTxJ
	EAaTSuuUg9q33Ua2U8gOxb3dXTxjd6ItJ9Nd1kpXPdTciE+OfunYWiNGJoOJwLzELwKkkfLb12k
	51R/MDYAuuNsWuqF3xiYlICNsNIyjsvj0Qkx+pX7TUQGv6KRTekWncKE7Chw6C7mgicJbPwHYtM
	g/Lu/CcP3v/RkRgtMEgYLj9x/WHKLdQjbV6WFMpUFmIEMS03p9YhqhKXy8wlTwLf/1fudD60rxA
	zqwVDa45WWywY2cbc465OCDXw0jPPBtHdvG88Xk5kW+jJ0bjEA/7hKfpy8256avpKZEmaOVNax6
	U4Zrrs807yUCl4KxzOmso3w7e461OS9Go1dRsd7Yhd
X-Received: by 2002:a05:622a:178f:b0:531:172f:79e7 with SMTP id d75a77b69052e-55d76a6595bmr795916171cf.39.1796294086088;
        Thu, 03 Dec 2026 02:34:46 -0800 (PST)
X-Received: by 2002:a05:622a:178f:b0:531:172f:79e7 with SMTP id d75a77b69052e-55d76a6595bmr795916021cf.39.1796294085554;
        Thu, 03 Dec 2026 02:34:45 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884d01csm359578881cf.21.2026.12.03.02.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:34:45 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH RFC 0/3] media: qcom: camss: vfe: Share the gen3 code with
 VFE 680 and 1080
Date: Thu, 03 Dec 2026 18:34:33 +0800
Message-Id: <20261203-camss-vfe-v1-0-d306e66476d4@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALlFEWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNj3eTE3OJi3bK0VN1Ek9Q0CxML42RDQ3MloPqCotS0zAqwWdFKQW7
 OSrG1tQBJBQQZYAAAAA==
X-Change-ID: 20261203-camss-vfe-a4ef8483c117
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294081; l=1633;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=9zsZ1YovqgshPuwF9QFRD6psYNYIrY3/8TAFUMoJBfc=;
 b=YOQZW3fojZo47E0V+120AN65ocRJL7gE2wTrw3wH8ugwBp8RVu90w1B794yrstfF5Ko9YGvee
 6+65d2AWJU+DhU9P/YBe4qswBQpKN71Y8WeQ71cPc5sjwgH+VBHPYdF
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b1145c7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cjixwdqhPDNTvw9sUy0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX/GAACs0c8pX0
 OqxytirXvOV+tYczkxIfGBjjZ0p4gk/tGrM+ivUDpEtjC9Q0gCP7JcYHekasIoQ0WItBU5EajVR
 i4HSxhVAnka8R9PaGF4xQgRG4YoQ8zheyz08rvD65dSDq32a/OTDSSjJcRNqg1rmbE+2DcPgiNf
 DMgYKhnbhmwWj3D7aKv6RprXATOQCMOMF1iqlfOYazIYXLFw2omhZHYJYtV8ed2dul+CKya2O4o
 jhl1AxbeMm9HFzHwiEcUJZ0ilMNhckUwxXiqsb6+t33nSU+QaGHheoBpQpqNPHhgmf+RaNL9cTG
 0jchdNw7VEQ7iplmRyLA1ga4ukikBb5s5PNcy08YxBsGSR8oyuOPlXecoeq2XRCW0lawjcrftew
 6dIO2iy3wmwtoU8fRDcYN7VQ9ocwidhJ3+GB9+5HRbYQkf8g50+gCkJJ1jN+T5Twu1Bh6tt8jxa
 mCal9/330cPS12+xN/A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX66/Zi/X6ZJKa
 rilqUezxFEx5Dju0mgH63lqT0moB7bVPaL+io7SMupNqGL6Npz8WnBwwt3rKlnUL1tncMufWgcE
 0Zev9oddQGg2b+a1zorjk34gbOGEOgE=
X-Proofpoint-GUID: 2eqqoNa4C12Mxcl-nyk9vW3fmJ3inQfD
X-Proofpoint-ORIG-GUID: 2eqqoNa4C12Mxcl-nyk9vW3fmJ3inQfD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030041

The gen3 (690 and 780), 680 and 1080 VFE drivers program the RDI write
masters in the same way and mostly differ in their register layout. The
same applies to VFE 970 and 980 from the SM8750 and Eliza series [1].

This series describes the layout with a struct vfe_gen3_cfg referenced
from the VFE resources, and moves VFE 680 and 1080 to the gen3 code,
dropping camss-vfe-680.c and camss-vfe-1080.c. VFE 970 and 980 can then
be added as gen3 layouts as well.

VFE 1080 keeps its split address and register update through
vfe_ops_split_aup. VFE 680 switches from line based to frame based write
masters, like the other gen3 VFEs.

[1] https://lore.kernel.org/all/20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com/

---
Wenmeng Liu (3):
      media: qcom: camss: vfe: gen3: Describe the register layout with a struct
      media: qcom: camss: vfe: Move VFE 680 to the gen3 code
      media: qcom: camss: vfe: Move VFE 1080 to the gen3 code

 drivers/media/platform/qcom/camss/Makefile         |   2 -
 drivers/media/platform/qcom/camss/camss-vfe-1080.c | 213 ------------------
 drivers/media/platform/qcom/camss/camss-vfe-680.c  | 244 ---------------------
 drivers/media/platform/qcom/camss/camss-vfe-gen3.c | 170 ++++++++++----
 drivers/media/platform/qcom/camss/camss-vfe.h      |  11 +-
 drivers/media/platform/qcom/camss/camss.c          |  53 ++++-
 6 files changed, 178 insertions(+), 515 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-camss-vfe-a4ef8483c117

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

