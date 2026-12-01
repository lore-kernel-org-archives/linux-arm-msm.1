Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117899;
	b=AmJmUNrYa5B4JtcDBbahIfpMW8LOp130NUPApdtz6rSZEGgl1RDVOaQccnra8twSbT7g
	 HACxZPJ7WpVjDyALAJ13rtL7otyAlxWK1/9mpuKtap8PIWMGxzP6brZHmD+2+g1+8Q6sN
	 yqkmnz3mr082ut0VQBtz02o+qyYPIGMrH/I5In6Pc+sxWlSv8f/dni+shQ1ov5YihhSA3
	 Knm+0wXle3qCw+5I1tAPKb+1gbFFAqVwUm62xWojeiXpZMhgNrQOIpiMx4MKanaPUqFyg
	 SpGws9b/ahDx8FqCTv/XQqfDj7av22JoQzEipF4aGNjfpDYHUvR9WApzTCI/E+JSGvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=;
	b=Y3xc6e9dtRJx/2C/SNJnaOmEp7tsoJCkLvo2GaFrqd38MBwE8LtoIDeKCn3SZ28azcHg
	 VxvGXm4z2X0RLkIrgYhAJ03dtnFHH14yNbQ5wSp0GnUAc2ipUXfQx+Nk7CQYMymjSa84x
	 cDGaRD7vePsCulbRtA4yqw+OtE/yxO7ejVZ4Y4D75Tefy1PAyXEpwNl0UQQOT6nsNgO0z
	 2ewvdh8YWS9FEGvmew7/wDjESSVhWZgtrwbPq2q9xFuosDsFcWjBS4h3jgF6mpPxJd9RZ
	 ED7npd4XNwcKlyGl2T0pRgITLRiEaOJXIa4WJcNefReiJwh4UlAaUpvQCvp5vqVSuog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkwVKZz4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EENbMMF9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A8B606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 09:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A8B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkwVKZz4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EENbMMF9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157QAn3936100
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 09:38:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=; b=CkwVKZz4+iSLr1jP
	t77zjiHEjlQwIw09U+2UG/PQTw2PSZSDG5IOlep2hgxBjWzT8+EGKS0JlRhz4i2U
	/7nTGMUwhae+ni68kqF7OVEytcbHs3xZNg8jTiIkBAQ/TpCo9VJifKxFjWdJYKD6
	1b1DpOzwK+G9CxTYQR2HvzKSfkbFuDg6XeCUwLnExqkm8BhCGBnNqgt68QqezOPM
	g8gVrwUUD4fajQSMg2DrXIUWmdaCjoL3K0L0YZ0VhOO3V5SZfh2yKBwOCI7VDiL/
	ecg2ZGeh0CM5CkDJZf5VApavsPwUbABRQXMU+Z0bWis7+aU0Nb05rQyNuW99ubTG
	CGCzCw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth13bg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:38:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5a5c05993so357805a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 01:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117898; x=1796722698; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=;
        b=EENbMMF9RGw3Oks9JXw6C7iCyt8hi4mKt10vVgpGtv5CW/oXI0zFuWub395LFbsdWd
         w7kedZdmn5jEkBZMFh4eWTShgAaoihKSnpgjzu9ve3TcOPiVKUoQNS8kImSZpED0inWi
         1BzET3Ntlp56rOsv4GdX5GE7CzlMIdPW16u3qmt/SwkIYIvO8DAUQ9zvKxZ0zcoL00ow
         +JwsUdNDq4RWsSuS8fc7rMJiDBqE/mx6TeJ2CW1sPmJAdV7zJaUZrYb+qID6Xi0n8uxA
         1snr58tQ98E4UGhkTHro9Af/el/078Tkj0ixOkvTfv6lSSfhAYK6Gp+zQo6G2u8CBIuj
         Kwaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117898; x=1796722698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=;
        b=27G2Ri6lId6UZ+ZWQUXklOZcGi1YE2xFPBSlaByNImAsR/PdppL/jg32b0i5RuoBrx
         63kQifKnWwVqvxcuAGrCWLkuK91mVWYFqmF2nFMH+zG1zmwi8HoWqnkd6pybVg/6+oho
         Ar6NRnCpMFMQNwm51Y2AEUx3fkOgcXocimSZJjVhytJukME0VU1+ijgxav6sQyZs8hDa
         CjH8Tvgb7DBpYrl/67oDP9eayfuGtppdUbcLpdiXdD9gbSTvDS4TTh4qblylQnO0fA1t
         Ul9H4eGyz1xGrSObj1373lkZyYbqzuetUE1URfomT8jspEHwLKl8jL1J7AlY3/Q3GtDA
         rK3w==
X-Gm-Message-State: APuU4Z9tSPHEcC0oxPbVAIRqQBQS2TQFFDgqbS/ee8RS1KfKGdX/pgLA
	P2lQY8dSCmdOSwZfv4whyYNVUkQ9zKUB59MSNdBUG4kMvQt+Kn12ywldFOpQanTdUY2SHQslPU+
	+UDd5sIIhBTOH9xX6pq8MFSD/TjbTo8ukZG5RTxujOSxTYZHXHErMxFs47PRORaK/sQw4
X-Gm-Gg: AZFdTZchd8HbmYDVrzDR2Yg5okUidCyphoTuWENmvbUcMMupo15CXwWEnE12hhIgbfl
	ruvgfYBgehNeD/qIkl2DLV6CyBXbitOdWU/jb34D95KhfvQqXlcf327Gv0LMWPRtt+p0TZK2b29
	QXkUnS0y1QHuDlx65by6eA4VAaSI0Ce5KF8vDWYjgK5c/DVZv4SoxjXnwdnp3xjCkuijo0+m501
	khVI8bj0CLh7qf7XCaZzAbyuUrwiovhnmz6+qR0kMDEibrikQxLSBY2ahQ3sh70mq+7H9NJ3MEj
	2Hmu6BraPKYh2pkMK6h2xL2o1MaCzcF6GeoGeSyJ0nDy3JWKw2KbSsW9d7luxZgT6SKYaptIHPJ
	asSdblCFgacxfwtiwm3//fz4Bnsmc65oaKWEGVfXjKrPldrtWFsy/iH3MUvjFsStLm/mtfnsKgT
	MXxfJdUFc=
X-Received: by 2002:a17:90b:1d03:b0:3ae:898e:a123 with SMTP id 98e67ed59e1d1-3b41c8ff729mr37621191a91.14.1796117897959;
        Tue, 01 Dec 2026 01:38:17 -0800 (PST)
X-Received: by 2002:a17:90b:1d03:b0:3ae:898e:a123 with SMTP id 98e67ed59e1d1-3b41c8ff729mr37621171a91.14.1796117897499;
        Tue, 01 Dec 2026 01:38:17 -0800 (PST)
Received: from hu-vjitta-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm28361475a91.4.2026.12.01.01.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:17 -0800 (PST)
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:07:13 +0530
Subject: [PATCH v6 3/3] iommu/arm-smmu-v3: Enable contiguous hints for LPAE
 page tables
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
Message-Id: <20261201-iommu_contig_hint-v6-3-674811c372d5@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117884; l=1056;
 i=vijayanand.jitta@oss.qualcomm.com; s=20260301; h=from:subject:message-id;
 bh=swQyxh9Z1tLhZzHTiZ70b5IMu0koRMw/89ymn/Kr+10=;
 b=hzpB6uu4vKf8cqnkqE6AbcaWCch1VdduyhC2pKqiEBg0+dQcEK84GzLL3XQp9RZGfPvPWdEqY
 CIA60YByqTIBzOd9ynB4C0MH4sc8LSt06WVCvzqfvvnIrYY6+6GRQUF
X-Developer-Key: i=vijayanand.jitta@oss.qualcomm.com; a=ed25519;
 pk=Lpi7Cs3wHe8KZtqvyci7FTOLzsKpEHKGCaPNZw+1zRI=
X-Proofpoint-ORIG-GUID: DXmNBKXtdAXucHa2vI6YkoFFf-7_9uOJ
X-Proofpoint-GUID: DXmNBKXtdAXucHa2vI6YkoFFf-7_9uOJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX3mA3aBmZnjAo
 fOmOC0kKtVbbWP5/FraBcs7m0G5GizGbPHPGMciuZUb2ityN3lrzpGFmd/TTRd8ckAp4Zb5Kx41
 w6QVr4JNTpsRBi/6Xi3KJT3ZDiIyipw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX5kh5ora5QghV
 NrFZ7E5jLVB1at7hh52NpgwVugKR9P1k4pN3LeS0VICQCy5ag8LJVmId4BBZOlOAbnr9BFepaqp
 3T0oTJVSmnwNcAf96cXOCQ/yXJAtyHLHDtw8glkl15ZSlo77s0osfJ7mQWsvW/jM40uWD1s+WcL
 QRBrCMpm5j9amkd2C1wLSci/h2MsiU/FG+tfhPeLEw1aMf+JEUrvVQ8SB0p/AF5YzCBNEJZNy7j
 nUhJgBlBQOH6tB5HkjrOBkdnl3OeAEUzB8an8wdPx/jqtB7F2CTF+p1moqxf5LhNaLCZyQTGu8t
 A1OGviG+4cksw48qne53OZaaM7C8Sz7SyhUcg39PT2iaF1CbfGKjCDktG7N/ukQ1pGwz6ebboOR
 zLY7+l0XumjeBQneYVS14N2tc5oyv/yZratVoUKxOORUTmbYiZxh1yC/TDlTNOHS1Cfcp65LpvK
 8+VqCqYjuMuJCG2mf6g==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e958a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=683lo2W1wTzxAyp6ci4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1011 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010038

Enable the ARM LPAE contiguous hint for SMMUv3 stage-1 and stage-2
page tables. The LPAE allocator derives the effective CONT mapping sizes
and publishes them in the domain page-size bitmap.

Dirty-tracking stage-1 domains also request the feature, but the LPAE
allocator gives ARM_HD precedence and disables contiguous hints there.

Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
index 5732f3ba0122d..2126e91244e8b 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
@@ -2928,6 +2928,8 @@ static int arm_smmu_domain_finalise(struct arm_smmu_domain *smmu_domain,
 		return -EINVAL;
 	}
 
+	pgtbl_cfg.quirks |= IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+
 	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, smmu_domain);
 	if (!pgtbl_ops)
 		return -ENOMEM;

-- 
2.34.1

