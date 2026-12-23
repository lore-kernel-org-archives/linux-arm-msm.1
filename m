Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985085;
	b=k6dxpEwumH6vmPc6xQRQcaV8PtH6mjgtufPB2RWTYXV4Sv/8a8MUF8Uiv1W6tODRr9u/
	 aOlOw4Odv9C6i6e2PJq2vGpmUL+RpMrhqv6Ct5pKcV/OuBlvyZxjaK8ydkNcpVwGwQxDW
	 YBrk12ggxbHU41y0KAdFBA/9H+jPz1HUQAYl0/2i+lwjSuueXD2qE4OknhsD2xWM6qVS4
	 y0Y8pDl6egJunSgqHbJ8Sq3447J3QgWHN/jYA/EVftBK3qE+CSIO3OYu91T51WMC+0nZ6
	 /zG/AQjjHrqO9SJDHV3VlFs3LS3B2rECvmocYMy1bCeepeCOSRJ7Aa3g/dYH+STMVug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dDSgkHv7ziXnWf9W3hsBUG6LiA5Wl6GDRHpOm23Xh8Q=;
	b=yorPJmTepqvRY66DaP/V2sHNoROutYVmpuGjpXKi2hq7v4rFK7VQvXsuutTo966WJPKW
	 0G8if06SJvlwtuUB2nQdSFk0kLYw5KIvkPrnOl297x3XjyLWlNRwHqHosuoIEgzB72I5I
	 s9lkXT61uGHXGSo3OYWiWntCzp8WE/NSpB0j3sxuhxh/dEx33rOWev+4uZjwb4u086kuq
	 lCr0sswS8rSrEFnM4xvHl+tuHKnx8GJR/iHQZHDp9UDd1x8vY/nbuGNg9IVSp7iX8bRAc
	 wHn3EzmdrOKBU5udxZUhZ1x2AukVVY6rayhSyL1G89UkThjbak8WP+BGwcLieIo2WPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lgWQ3wRk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="I7g2tg/e";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C97D606A33E
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C97D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lgWQ3wRk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I7g2tg/e
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0DIsG2614986
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dDSgkHv7ziXnWf9W3hsBUG6LiA5Wl6GDRHpOm23Xh8Q=; b=lgWQ3wRkK0SDToPV
	kHOzxjUPDuZb/HIT29g/L/TGzIdHb+XtYhpodqHz7XT3rSpsCa0WasUnJ6mChyFC
	dYvI2Hp2qOZcLyO6y22ZHHgSW0/4+sA3Bs21c3D/w4eKB7s2IME33UhNQT1LF+7t
	jdwvlFs8n3D3RMnAniAy5w0eLa4nhM2xmfzzHqNCwNfMwVX20bi1dVN2cF+OocAy
	FQw6nurDQ7scKx+fg+hHM21SQg85t/yjx/3TOBDTxETu/tQv+Jd1kKbK5+kpPpHZ
	Dtdzdv6yWeIBmgF8iKo2Gmvvn7rDSufVIBZhl5gxNC8vU+NVMD8dqqiV2g3ckXvB
	rVNoYg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp00gm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso318259185a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985084; x=1798589884; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDSgkHv7ziXnWf9W3hsBUG6LiA5Wl6GDRHpOm23Xh8Q=;
        b=I7g2tg/eXoCDKLuWsqVM5xAlYJWvulJRCwOrPJpIxwafFW6VNPRp0jckb5C6s0NRXW
         4HteIaL64D2kmanaYyrsx9/IxaSor3Vof3Klf5gIrUYPnHGuqm89b3dAvElyELSOhAJu
         98TcniOqdNF7ZrygTtle86Oy3KMy9DZEF063XkBO3c4O2t0UGA/RkX/kur39iPGzgapv
         tfUbJy8wqqBXt96h5PnwGT2KVLl3OJniPQwyz7IbwE7/CssRB7/fb624hVTB1yQVAMBA
         u4Q8X4L61BQssAa09bxhCsSzVgXwVlhgNaq+weQizwxta2L/klG0mCiIAjsw48yw67C5
         y0LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985084; x=1798589884;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dDSgkHv7ziXnWf9W3hsBUG6LiA5Wl6GDRHpOm23Xh8Q=;
        b=N2nV6/90ouuELwL1gCZa4m2ZZvbtyG5uY+4IAtK8efErfZWCcwo2wzNuwcRQn1kD9R
         AG56SvtvOMhx3+slejk0VUmokDEp2xN26N+gaFhACZQLhsRpO/3lupL8lMKanYnyf5en
         LuL1pFn8dDtI/Kt7C+SxcXJw/DTw4OFdrVgtDXDW8B+x4d+DHqG21h9t5NceoBe3wYKJ
         YVnIQb/lA05aRenuulXOv6VSOq+utVFJeN1Tt3IBQp9EZE53zik1oq1FijDbL/V2Zsng
         ksfct6QKb/TMw7Adp8ssZee7MKQAwQNz2reWKrGhLMOyXCsmeT272TcC/cHhSp3+j8EC
         uqZQ==
X-Forwarded-Encrypted: i=1; AL+hErE/RbH1x2x5cYvgSM6gdTDB6XW6RLpTDJQf4TRhDhGhGEUpS0yW1a0yT41ekze6vusTjW5Z8n503sivy/cx@vger.kernel.org
X-Gm-Message-State: AB4q+uH8rXGd8A0xxuj9le5oWZhOYOTt6Dh7ZCeTdTFJcg+aZgdhGhC0
	3N6nOQR8T1qsisyRLwE0fCs2P7/27yJXFD3Cl42srkl3Go6sQFUVDS4RJKj2UYzOj5c4o2uIhrU
	8jKqYaHfmHtuY+nv7vQ/M5jzW1kInTf6C8BybYGMEr8Of3mOcIYp8nVJ2hYhQklOe8EPV
X-Gm-Gg: AZFdTZeO9oBUvM3AIC7qlOsQEG5WaOvQNdso+zXMniXskqBVnDaEtFgp6RmvWKNuSmk
	6DaGyOe99CY6tkcJvMALRihsuBz/Rg4WKAhpF9MeTeEn+jyVDQkYgpso+eAs00hPfNQoOFRqeXe
	+WnTxcdzheTKCKsKYTZQiCXbRFTNdtJwLJ2j1XELvhWL8/0qsY1cRkQcRdcHPQR4z6Yei5vmN21
	q8rsf31EEmTbYkyUT8ZDfR1UNgSNxhN8afr3rW3m3ptHAu4FYsE60b2SJMpcKsc4mUQGjuRnQAm
	XcaO/DQgXirxljhLvvEPaXfqCydZeV9prmyTXesRbWKHGJFL8+ZISLZJBLe3LL41Ubb1Sfj0Rhk
	ZEbWEm+E89OCZjIM+tFcwsFewTQEu3N2FYuYIyzXg/HfS6m5YkI6kb7v7FgHvMmY3yc95uPsMZT
	M2jWVm99vvY/2Rrk8Si8+LQpXu65dfa3BgtjDLqcBo/QJUdzELm0JKXLwVk3ZX/3xx7DfeFSnm
X-Received: by 2002:a05:620a:1723:b0:94a:d07c:c4a with SMTP id af79cd13be357-9562c2ecbebmr758596385a.20.1797985083722;
        Tue, 22 Dec 2026 16:18:03 -0800 (PST)
X-Received: by 2002:a05:620a:1723:b0:94a:d07c:c4a with SMTP id af79cd13be357-9562c2ecbebmr758591185a.20.1797985083208;
        Tue, 22 Dec 2026 16:18:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:06 +0200
Subject: [PATCH v3 12/19] iommu/qcom: restore context bank state after
 power collapse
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-12-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7207;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=mzT+t29qyNxuuPINRDVQ5KvQ3eO6DKuipb7B4r7V11Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMDlNORHYnAt1HcTvz7wy5JR0m6KwXHxGp2q
 ALJetmU76SJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAwAKCRCLPIo+Aiko
 1XnEB/9TXFQt8O0osmAoCh9i7i4ugJp3YORtuSSaQKZoCSK5f0OvDgQKhvm2iO2Iuse5z91AE8c
 Zs6DNpE1DPga1ZiVnrxWkIHGliBcKmffYauJQmAMqMG0/mLdKoyCumfJ7cdcOQ7mceM4+rr5p8o
 s6zbk92mFIBmLErq4+d5tedoeO58OGeMoZC+6tIxvJNK11iJjy8hLv3/vOuz1K7h2diwGLYCZUO
 yy4TCK7cUr8B+rErPn8iKaIppAEqc2apEpRrFSiGF+DJl8MoKMooRKGLryDkFO/NKt7AEIALBXd
 qiOL+sL/yKO1TKG/8rtzdlst40GybVhmN+LE1UhAFpDAmzKy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b133c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=EEbnbuBxqeMjtFnrIkYA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 8f8avEkWZdgcB6PDuaUIcQLhfYvAj_DU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX7ybylZ+LevQS
 PTG0PbGQt79/gCMLKOT7XU36VKGPMQF5rZLYrZBTGu+ZKhzlqD/lsI89OvnJZRZ5OaU8aY2vZqD
 M8EOvIYj+qz7hrj0eS5ambub/obP/o8=
X-Proofpoint-ORIG-GUID: 8f8avEkWZdgcB6PDuaUIcQLhfYvAj_DU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX3f1qrw/0RHBu
 steqN2ABpzJ7QpKp7jOaYyAd/zJp1FFG8mfpwt0LxTA4SH4BFxEo5aAyzKmU0GkWRpjZ56jpwEX
 CNYYQgAdQVAwP8S+pckulUb5spZJ2k6qwrACm5uhjNt/Avsue6gY/TlBBySizINHeeVXeFy3Tn8
 oIxYAuKqqmR/uPKi8KdOVng6gCGzllisNysqXaciVlTvcUFtelie6osmMqxkv5lgANLxtV06VCc
 YYLVOYKPrBL+9beIThPGEU6I+CY1eXW9xbAXlo5bj8kuhEu1I6zOyHg10jAqLknN9cO3v+R64r6
 3R4fMUSfCDVP/I6BjIAWJJO7taJ3YaMf0BRQOXozCKnrR1Kzh+R2GYxKuPVoHXcLeq+K7JIfBcs
 a2ZrIBuBKyEgRl+leA+Z9ktmyw6/dSRBZ0hUfc3+5dI6ukIw4sxXFe/h0wJCfpQWQuxoaZZTBOW
 Chfx6i/ijnnvipPCmzA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000

The MSM8974 QSMMU instances sit in MMSS GDSCs: whenever the power
domain collapses, the SMMU loses the global and context bank state the
driver programmed, and the next master transaction faults or bypasses
translation.

Replay the cached context bank programming on runtime resume, for
instances that opt in through the new ctx_restore configuration flag.
The TLB contents are unknown after the collapse, so invalidate the TLB
of the context bank before enabling translation again, as the
downstream driver does. Attaching a domain needs no such invalidation:
freeing the page tables of the previous domain already flushed the TLB
of the context bank.

Runtime resume can run concurrently with attaching and detaching a
domain, for example when an attach races with system resume, so
serialise the context bank programming and the domain pointer updates
against the replay with a mutex.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 81 +++++++++++++++++++++++++--------
 1 file changed, 62 insertions(+), 19 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 820051d6b6c7..2bcb5fb8839e 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -49,6 +49,8 @@ struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
 	/* the walker faults on the AF bit despite it being set */
 	bool				 no_afe;
+	/* context banks lose their state over GDSC power collapse */
+	bool				 ctx_restore;
 };
 
 struct qcom_iommu_dev {
@@ -63,6 +65,8 @@ struct qcom_iommu_dev {
 	/* protects powered against the shared fault IRQ */
 	spinlock_t		 pm_lock;
 	bool			 powered;
+	/* serialises context bank programming against runtime resume */
+	struct mutex		 cb_lock;
 	u8			 max_asid;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
@@ -80,7 +84,7 @@ struct qcom_iommu_ctx {
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	int			 irq;
 	struct iommu_domain	*domain;
-	/* programmed context bank state */
+	/* CB state replayed after power collapse on OS-managed instances */
 	u64			 ttbr0;
 	u32			 tcr[2];
 	u32			 mair[2];
@@ -136,23 +140,26 @@ iommu_readq(struct qcom_iommu_ctx *ctx, unsigned reg)
 	return readq_relaxed(ctx->base + reg);
 }
 
+static void qcom_iommu_ctx_tlb_sync(struct qcom_iommu_ctx *ctx)
+{
+	unsigned int val, ret;
+
+	iommu_writel(ctx, ARM_SMMU_CB_TLBSYNC, 0);
+
+	ret = readl_poll_timeout(ctx->base + ARM_SMMU_CB_TLBSTATUS, val,
+				 (val & 0x1) == 0, 0, 5000000);
+	if (ret)
+		dev_err(ctx->dev, "timeout waiting for TLB SYNC\n");
+}
+
 static void qcom_iommu_tlb_sync(void *cookie)
 {
 	struct qcom_iommu_domain *qcom_domain = cookie;
 	struct iommu_fwspec *fwspec = qcom_domain->fwspec;
 	unsigned i;
 
-	for (i = 0; i < fwspec->num_ids; i++) {
-		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
-		unsigned int val, ret;
-
-		iommu_writel(ctx, ARM_SMMU_CB_TLBSYNC, 0);
-
-		ret = readl_poll_timeout(ctx->base + ARM_SMMU_CB_TLBSTATUS, val,
-					 (val & 0x1) == 0, 0, 5000000);
-		if (ret)
-			dev_err(ctx->dev, "timeout waiting for TLB SYNC\n");
-	}
+	for (i = 0; i < fwspec->num_ids; i++)
+		qcom_iommu_ctx_tlb_sync(to_ctx(qcom_domain, fwspec->ids[i]));
 }
 
 static void qcom_iommu_tlb_inv_context(void *cookie)
@@ -257,6 +264,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 				   struct qcom_iommu_ctx *ctx)
 {
+	lockdep_assert_held(&qcom_iommu->cb_lock);
+
 	/* Disable context bank before programming */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
@@ -282,8 +291,19 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0, ctx->mair[0]);
 	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR1, ctx->mair[1]);
 
+	/*
+	 * The TLB contents are unknown after a power collapse. The ASID
+	 * registers are more than 1K away from TLBIASID, so order them
+	 * explicitly before invalidating by ASID.
+	 */
+	mb();
+	iommu_writel(ctx, ARM_SMMU_CB_S1_TLBIASID, ctx->asid);
+	qcom_iommu_ctx_tlb_sync(ctx);
+
 	/* SCTLR */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
+	/* Translation has to be enabled before the master resumes */
+	mb();
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
@@ -348,6 +368,8 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			continue;
 		}
 
+		mutex_lock(&qcom_iommu->cb_lock);
+
 		if (fmt == ARM_V7S) {
 			ctx->ttbr0 = pgtbl_cfg.arm_v7s_cfg.ttbr;
 			ctx->tcr[0] = pgtbl_cfg.arm_v7s_cfg.tcr;
@@ -380,6 +402,8 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		qcom_iommu_program_ctx(qcom_iommu, ctx);
 
 		WRITE_ONCE(ctx->domain, domain);
+
+		mutex_unlock(&qcom_iommu->cb_lock);
 	}
 
 	/* Publish page table ops for map/unmap */
@@ -485,9 +509,11 @@ static int qcom_iommu_identity_attach(struct iommu_domain *identity_domain,
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 
 		/* Disable the context bank: */
+		mutex_lock(&qcom_iommu->cb_lock);
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
-
 		WRITE_ONCE(ctx->domain, NULL);
+		mutex_unlock(&qcom_iommu->cb_lock);
+
 		synchronize_irq(ctx->irq);
 	}
 	pm_runtime_put_sync(qcom_iommu->dev);
@@ -900,6 +926,10 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	qcom_iommu->dev = dev;
 	qcom_iommu->cfg = of_device_get_match_data(dev);
 
+	ret = devm_mutex_init(dev, &qcom_iommu->cb_lock);
+	if (ret)
+		return ret;
+
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {
 		if (qcom_iommu->cfg) {
@@ -1006,6 +1036,7 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 static int __maybe_unused qcom_iommu_resume(struct device *dev)
 {
 	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(dev);
+	unsigned int i;
 	int ret;
 
 	ret = clk_bulk_prepare_enable(CLK_NUM, qcom_iommu->clks);
@@ -1014,17 +1045,29 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 
 	if (dev->pm_domain) {
 		ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, 0);
-		if (ret)
+		if (ret) {
 			clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
+			return ret;
+		}
 	}
 
-	if (!ret) {
-		spin_lock_irq(&qcom_iommu->pm_lock);
-		qcom_iommu->powered = true;
-		spin_unlock_irq(&qcom_iommu->pm_lock);
+	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
+		/* Restore context banks lost over power collapse */
+		mutex_lock(&qcom_iommu->cb_lock);
+		for (i = 0; i <= qcom_iommu->max_asid; i++) {
+			struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[i];
+
+			if (ctx && ctx->domain && !ctx->secured_ctx)
+				qcom_iommu_program_ctx(qcom_iommu, ctx);
+		}
+		mutex_unlock(&qcom_iommu->cb_lock);
 	}
 
-	return ret;
+	spin_lock_irq(&qcom_iommu->pm_lock);
+	qcom_iommu->powered = true;
+	spin_unlock_irq(&qcom_iommu->pm_lock);
+
+	return 0;
 }
 
 static int __maybe_unused qcom_iommu_suspend(struct device *dev)

-- 
2.47.3

