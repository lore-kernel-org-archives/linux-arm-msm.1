Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503904;
	b=V7xOVEYCSwXzt9wb34Cg5zbeB5Fj4rRbNx5yteXmajAvZhyhAFpBA+jse7vEe8Si/PPL
	 wt1G38gdqU3KxMz3Fiq1fK8Y0K53R3tSd8RZywXsehr733xNFHtAa/lQdL4M4inx2ANSS
	 NBEK6Jq1m1gNi7QLctnfxIT8i6chOyPfcxgY614vVa9VpkTKPoE9OmypB74MDPyGSok6K
	 1P5BHO68fC+FS261HES6iZ5aami9MPjiX3xi18zZJIjNsGIO6v1cY5NYf7XaXIi/yzvA2
	 QLjAnCoEaE7bPqR+bqd23ceu/z4+DkusA0OQch/xQ2hAsX1RmRDTmC8HBycBTZQi48g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=szUYl2W5ajrXu7dnieLPJRz+l0Z61kVWUqMzTJXae4Y=;
	b=L0Uilf/zY7QXhNbtljk/8MixGQ0fS6t2qPwX0hPVEOkncJUu28t4u8QsWV8OoqDr6V3T
	 Cwekq6h0Y9Eyva/dvOyKrC3bX/lwrLqzOjuF3II6uq8jV87Q6OX4HMpjyDlOq/dkd7KY4
	 4aVyhnFBu98wQcDMj4RYt7/+59l+Pkaj5Ucq1gxDkqv86Nr64xmBbjCVIOqW+GCk0n2fQ
	 QFUty31i5QnDkc3KmlxaidxRNWVJHSxXsWyGbjST3I/2n2WfD75YEgdi41xS+303ihfw5
	 ZisK50f2twspmAZl6q3zmPsrYV4+oTj4vhJiDwlky8hM7tsjdNG9ZbrBEmMb0YzKU9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm55Ix57;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F3y5Xvmi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71871606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71871606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm55Ix57;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F3y5Xvmi
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bnoM1859756
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:38:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=szUYl2W5ajrXu7dnieLPJRz+l0Z61kVWUqM
	zTJXae4Y=; b=Tm55Ix571SEm7/XfB7NsTZR5WTuSCWk7ZDlw1IY6A8+9eZmDyzy
	iU9K5qTaeru9jN3Z9JAy/3V1X5vtgW5OEysCx+OyAuOksAmsbFwU1/440C+T4Vy5
	MhScgx30dt8nRf/5ORfXBwc0USgljLVKz2ZCQvLEYOmUc1fuYmVdG09P1dDYbnyL
	bTTOsJlhmfza9D4StcAPeWjT3IKhGhnn8cPpywYAyjCTLWoPZ4aYuvcLoOPmSh0g
	noJFdd57EqY+rOs5dbxJbCVOMfMJehv2ZYfNf6lHtWjdOxurgt6+QGzYI+ldk8mJ
	vxvWDhnoKdWXE4sKz2HgSE+iItwLmMPrtsw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cj75d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:38:23 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso775167eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503903; x=1798108703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=szUYl2W5ajrXu7dnieLPJRz+l0Z61kVWUqMzTJXae4Y=;
        b=F3y5XvmiSrvC6DdlQaoBb+HkVBOwkYQxipe3gdR8luC102oLYFFMpvVeIe/fuB7/Hn
         AxlIn7dS4JA3vjmQEIcNNko7Mj/Ri73u+3EpHOu/Qc3YAVYgG+0VrLKTxyaOQmq6p0my
         /D1PVXAoiqhr54MusFlkOrZ5fvAwg706SkYiIPxZsjXpATj5mNgdb8HrdHxsFejA5Idp
         27ukl3jedeKzpw8rS+S6DIIDO4dbjQjHIALiSNzidFsypiVbZxj4y5MtXC+7ijJHdUgH
         9y2UiCNmu+iMBO6lkra/VqetyTJu5AYz8T8rFI7PkXS0JInw3lzCNd1uiwiLHzaL9bVM
         BC7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503903; x=1798108703;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szUYl2W5ajrXu7dnieLPJRz+l0Z61kVWUqMzTJXae4Y=;
        b=dbpPlFb/mjE0Esh3l8WR8fYTSgMv8K9QRMtJ3QjoSel3kpPa/w7ejKdQTjHGpMjWz8
         sdUQtClM1cUdwBDBgdSZ56baIx7khFnKIPn1LdEWJstmbCNWz41Z/YKEBZpaYz+9+nWe
         37KHJk+3MKCx//y9nzA3jwtwHpr8s14tWSW552o93cPj/d4EhgzDv316nqlA1iHK9gEf
         ZnNWEsx1eh+DHY/Qw2tpo53QbF2Lt7MdjWUjHno9ky+QDAt197n2K0KMlOhhfcojo8CL
         fmjmjJuVOXvM/5tLSDlLGkFd9kkLYPhWlBXlLHnC3NYGUF/OH5mfIzz8yczo6zFSPDe9
         MiLQ==
X-Forwarded-Encrypted: i=1; AL+hErGqkw968P6Rzf4nMpSMvxUEpQ6hXtpCbAutWEhhx2JkmOmg4HJtuDFLyqkhe5e7B4Z2VhufibfPoQ/eKNTU@vger.kernel.org
X-Gm-Message-State: AB4q+uFrRg6q4O4acyzKCDWeRawv3N0COtz1+KylDfJsJX495MPfNkyg
	+CfLmWtB1kK5HLEKkeSwvfzmD55Do7Rx374RseWoW3lF2NID+S7ZbqE3y5rIT/F2lLH7qKyVajy
	DO+FIOzagYGXb/u6t4phVlPadKWG4uO7/kzmol2iSGwL1ZI4Y/YXu1IKm1CiKuJzje/53
X-Gm-Gg: AZFdTZeuFN19g4qZolof0lxA0EaJxyr0hpXnh7cIyB4lcTi139RrvpqH51uWlI8DTNz
	ghPIJGYXqjHETXBeVWFSpdkwcTsuslvdBwr6Jby5Ktpnco9oJtab2PY91sXJNpJ+1489BDPw3rT
	DNXESqxZ7qQ+L1J9k5dvtyrjltk/tB6891PCp0Wk0dDJjKdc3w5W71fWfvnstaLSK81ZJk0JX3Z
	ouPS6c0Zm6nHbi0fpekXNQg7862Dtu0V89myk3FM1DWxWfqL0L2rfTaoPl6dB+xypzB9fMdqhqz
	CG1dH7cyf3FWH8+/f5qT8vnaZx1P4fCD8faY2AOQlxc+nEptCq6p9Sro0AmTv+e8YOUZ6sGvVsA
	O26MixAkvJxIceE8Hb4JpTgJ6VeCzD5nlJwhhqjB3aRNNBlTtX8ZtqBuyoaZoUM/V3E3OQPNs2z
	TUE0NpS+xumHwCkuPB+rD1SV0DzBKNp6DDQc9P27s7XhYF6yPg
X-Received: by 2002:a05:693c:4512:20b0:387:4916:5f2c with SMTP id 5a478bee46e88-38a726d3865mr1202304eec.31.1797503902911;
        Thu, 17 Dec 2026 02:38:22 -0800 (PST)
X-Received: by 2002:a05:693c:4512:20b0:387:4916:5f2c with SMTP id 5a478bee46e88-38a726d3865mr1202272eec.31.1797503902202;
        Thu, 17 Dec 2026 02:38:22 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm21493606eec.9.2026.12.17.02.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:38:21 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, will@kernel.org,
        konrad.dybcio@oss.qualcomm.com
Cc: robin.murphy@arm.com, joro@8bytes.org, jroedel@suse.de,
        sibi.sankar@oss.qualcomm.com, rajendra.nayak@oss.qualcomm.com,
        iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] iommu/qcom: Undo the programmed contexts when domain init fails
Date: Thu, 17 Dec 2026 02:37:57 -0800
Message-Id: <20261217103757.3764736-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX4ODSPRzlAcRI
 AmbZYHt1xmTib1p1XE8/i5vuCEypTDa9U0l/V+cniQwdy0Db7/hKfAnODGubWcRfapXSrrCMSAD
 mblbW4/4nx22eJy2rS3D7mUXjKtzNdc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX0v73XkKpRW2E
 GcS/L+VehMlYrpuDuVbCVvo63an1/6wz4TTHrhKZ+gsybY8S2kx+dIRwx+MVVW776mh1eMZLm8L
 vbWpwk5sIR6geZ3wXqHZTWnGs0qVxLpZQVm/f0F06AA+TzSvFw3v5JVLVkj4+j1GbeMl0Ar6+et
 1GC7zZ3+8/evflCrpbBJdVXILu84op0kzr32eECeF29Db6RcCXzm1c49ZfnY8Hj9qshjX2rdeE1
 tDYY9vGitfmqtDGiMjO0iwNHxWws9PkJWiqI8bnIAa5w6IIuDzvkRvFxz9E6dacHck5aNCLfipo
 uXWG/XkFKt4rtkJ52cmq7F6ZxgHn5hYYQrgSBEy+lqPW1pV7xtL6NUva/NrRIzbgj9A/BcBgwsV
 VMHDu0cz7bF+6T5fko8R6cf6laS38pwz4LA7MpvEygf3KB7+hdKOZmuhKMrC9o8JlH50Wah8eN2
 zMVwgD7OHoRFai5Ikgw==
X-Proofpoint-ORIG-GUID: XDhd1lp2kk1Vg2CEJ6yyhkV5566BYeFA
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23bb9f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=UxMjNYCKWrB1EWhFOVcA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: XDhd1lp2kk1Vg2CEJ6yyhkV5566BYeFA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

qcom_iommu_init_domain() enables the domain's context banks one by one.
If qcom_scm_restore_sec_cfg() fails for a later context, the error path
frees the page tables and clears qcom_domain->iommu, but the earlier
contexts are left enabled with TTBR0 pointing at the freed tables and
with ctx->domain still set. The hardware can then walk freed memory,
and a later attach sees a stale ctx->domain.

Disable the contexts that were already programmed and clear their
domain pointer before freeing the page tables.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Found by reading the code with the help of an LLM.

 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index e5af6de4bda4..4652029e75a3 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -257,7 +257,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
 			if (ret) {
 				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
+				goto out_unwind_ctx;
 			}
 			ctx->secure_init = true;
 		}
@@ -313,6 +313,15 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	mutex_unlock(&qcom_domain->init_mutex);
 
 	return 0;
+out_unwind_ctx:
+	while (i--) {
+		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
+
+		if (!ctx->secured_ctx)
+			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx->domain = NULL;
+	}
+	free_io_pgtable_ops(pgtbl_ops);
 out_clear_iommu:
 	free_io_pgtable_ops(pgtbl_ops);
 	qcom_domain->iommu = NULL;
-- 
2.34.1

