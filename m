Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155108;
	b=qmFTapLXcYZAhtju8NZMETnza7FnGu5/YFXIp4O9/GkwEiyFyn+E6i8GzD7dRoRDXeLg
	 4QVI5hepkM5zIJeAJhjqPsjcITqB0P84tWQk7dlZPc/4zozx7+0L+GoTvdEMIb+stfBHN
	 9ZpbksT+M7V9mY/YqmK7O85+ydB3l9xbUE9ElmsH2B8sshkTzBcIdRftjGrrShWJT+a/B
	 d9kGjt0llaqFKVJpQqewNFn7JWUDlQjDxwswqJjTxQvyuEKWBb9rFYZ8Bz+6hBxTxfhYp
	 vuQQ3kkHDyeq2/FFny4sSExnMCUEhjSib0VNlxzyqquxl0f3UTpM0xpm/IYWxDCTkJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155108;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=;
	b=SbOZp5dldod8IDc57qMhDTx27MrUy4ThyA1GoThv6uh/IBeKV4zd9aWUZB/M1cU2VbKA
	 M12p3egPoealQzUkL+0oDkuS2lbqWvCCtp90zutom34nDJdoAhpKNPz4rF5SyZucgR4dN
	 EykJ+JJ5WE7B4yRlDLFY4Ro0AkLv+iAopT3fFVYt4w8U/eFFLD4bMAGwD2CWbJq1FvU4O
	 Czgziji7SDjUMIJ7XCiSBxIrJ67DzoGIoq6nq98G5K3CsTGFt3uUMYj8uW+UALEWPH48W
	 fRIe90t5wKueBlryJRUT+6J+yIgPAw+OgkDfl+myAUmuiGt1+LHIujVz1W/uxpbZtFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lgT6ulGI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EnhLZwpu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B7D606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lgT6ulGI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EnhLZwpu
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKxZJI2550762
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:31:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=; b=lgT6ulGI0N9m/VMz
	7S2R3Gp2IqwZtBCY/XDnZ+3Op2w1ZOm6SGYQawsryFN7X1RFpwSHGeqYwXVKWlAs
	cZMlw6Zc8uCEXeKqka6iScNyNkT4ubsBArnbORPctGFG4F7nIxL3ZVCGMBf6Oeen
	yC9dWB/fCdrXG4jE0z4tjC9i+yK17c2X8RIw5xwA5DJQ/MT8wwF9N9+QQQLPjYfN
	7xbdqQeRjFRRQlCuAaWboWZtAoK0MT4ok0kDakWjxoNQW7CnQDP7FuBWQQWUY0Ij
	UqlMtoluS4Tr8ZnDfpXTIcWkLGkIatLAXSQUhPCrxC249yWlvk4/eTvn7y9cxOaE
	wQkCmw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamv9jt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:31:45 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9538d0fc59aso651748585a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155105; x=1798759905; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=;
        b=EnhLZwpuDi43xrQMPY80jLRiflcQEUYR3jxUH+MEZn0zzIkZY94Go981SiAajQ3b7f
         8nEeouvkeAnMRSvyFNaaD2sUmehAJy9bKrUftCG1RwbVMgV0n9hzVUaHpIHJCTDee1hg
         iGykMnQxlMkIqESOWeyQ5r4FR87DhfSboO0TH81DtUP6fC2S5GWg5CAZUUaR89nh8tli
         OBbfNTNu7tnkOmAqCvYdBjTeyODhBNkwcJyIGj4lteV0GK6fJBG5UUFqn7i13dn/vZ+V
         qYTcjwQ9qv+cHgLOqpQo/jMeUUb4zb6lamiHZtrha8Gz5cxjt4S3U51kND9/2QpAj63J
         BUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155105; x=1798759905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=;
        b=q1uJkO/kc1QxlqumY5rAhq/jko57gXSUPwUqLrj11hw9omZb9olAVZ8PkQJJXGDAXM
         EFeYtRpzj8WLRRZKArxiAh8hCrhokSM9sdSPdWPH76d1zuk2/XlU6QAv7mYqg3VT6xny
         YrmK2REywCtwXZkBK7aN015OsQp41IilH+WVH9Hx6SCHwe9y8Qjg8Di7zuKgyOCubHTz
         SMhtGyKgMKhgmVoy/sLn7IfCcBLtQ7qYWz5Jt0e4qLStWFutDrepqadV7xQa5ivwq5VE
         e9uV0yIbr3cEjKr1+rMcdxd6hlw0PdBNSoTFwh+9LBjXw3vbs1KMMUGW/w9VStrCr8Zm
         waSQ==
X-Forwarded-Encrypted: i=1; AL+hErEn/jZFYZP0hd5uc1GDRP2KXf5Vxq+6BcB4q0KDJrmjE9bSeknrTWm8s1Kf+yJROeep6O7uIlk6sX8Ra/qd@vger.kernel.org
X-Gm-Message-State: AB4q+uGCGPWSdfsQLTqiLRfAGsB8nNjcKUReHqCt6hyO0LXQryR7DD9s
	YPW8qF3w6MS/v4BXoiVwXlrdOaze8mAr/Xdm7hzeDlFxwrjHR+t7qsiF3FO1J8k6BFzRG7p1TX1
	qDbQPav+mmAEzIE9x5bB0XVrYDlFIftCKldUjpCKAEc0dTeF6vCc8b367G0CQXYTqtCJN
X-Gm-Gg: AZFdTZetdpB2V6PKcV0mZQz0ljiAnM2FtxdntIzpqNSR+O97zu4z8ij4NMa9RFfvnso
	FtUK2PfRKv2U3hcfecBQEwyYLiMoXNr+HGhtm/2A8c9puKwp14cSuqGshJnsKRtdmTc109eirwr
	E7fXHnA1COCFvVH7FkoB3JkFXwxeqjMisT+LRbJUU24ywe1iKRhFm1wWSXdnI0O2dm0RGVzYYoM
	mVcoQByOxIzHffh6CZTRtI0KTxVOhQR7uuK173N7JcobDrAgyHivPwLkyMpdnPUtu3V+HegLGTA
	nCQ6xwlpZ3qb3Wy4qFhFadlurK/TknyHNEd6znE5Sk9WnlhDDJNLkBuUeU19J4lMrzjdYiDoFA6
	VBnKqGbkXxKQqeKhJjD50CPYRMNaoar5kpSQjpgcImpXhS93PUruSBPuIceeTPrAD9OGw4EnKtt
	TZYY/VDorOINlsGCZweRltVGF3KhDs32TxhmGmj/xzp0doKBfJZzoMRjbHgV82JxXx60UWWoNO
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr1881224785a.18.1798155105243;
        Thu, 24 Dec 2026 15:31:45 -0800 (PST)
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr1881220285a.18.1798155104671;
        Thu, 24 Dec 2026 15:31:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:09 +0200
Subject: [PATCH v3 6/6] iommu/msm: enable the clocks while probe programs
 the IOMMU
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
Message-Id: <20261225-fix-qcom-smmu-v3-6-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Joerg Roedel <jroedel@suse.de>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1619;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bbzb92wze6mkfru6hJk4IZtpzWGmX/Qt7eAU1Okq6N0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatFSddqBgd83dqfsT2iqdaPmCwkFmxdPfVQs
 OSb0+FQyieJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRQAKCRCLPIo+Aiko
 1ahGCACMlfiHWrjZ42LLMv/75IkSl+tXwY1XUIrJUIrPonzpq5qV1wo7B9f/UVU5tJxlXH+q95R
 kjL5L07jV6O7MiNAQRoHcEFb5rxjFmPyuR9MNJ7WmHccc6Y6HDWVpSQsbINF45uAmNAA5kGjRMX
 sgsdPgPgSkEgniCQRcdYXPmIfE9PsR7STSC0yurZckdyxKHsFNdGq+DVoyrBnURmevWZ0UABJdO
 o8Kgq7dxAiwwRhEaPpPyLPa72tKdKPvpq1MMOpc2sv5rrYOVMT5kRZu9bKqzHbYw7WiwR+yPkrz
 jNcuFQZnj+nGhInX8By7UmlF+3bKVSwKqRWvVwcNgKuwZjzZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXxslg4QN8Is/6
 rIsIA3RrHTPgBchicV/ur44fnvw8W6Kk96wqEuasoxavERPe18ct1oBRauZL+jDWTx8a7avS9cZ
 loGYHv+rXk2TS8kt33J02DUWkel+xbU=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2dab61 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=cNpOhEZtgC5T2ox3zB0A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 1sarztwv51mVyG0pkQRj4qXQFgqlsISg
X-Proofpoint-ORIG-GUID: 1sarztwv51mVyG0pkQRj4qXQFgqlsISg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX76kWnPCpZ5EC
 OejB9PTAHnQCjA7wr2+0Lf/iu7xsH+qgtU7R+EQ5EuFC9RzgnwT3deNbZ7b13J5dLzMdGEJAgv9
 CXSgLwDFdjldd9oznlQe2C0Qo3o3Zmg2/biMWLXOUaNAXC2LUwN4P3/AymEiJXUkSTQAeI2vzwz
 zAG7O5lHmWac5KOa//nvLgBdYBBh1Mc1uPay/Ry0cXPUASVebmtvktIfZ3vePBNsg5DHFHHYbY4
 n6LERdwOlLBCg/2jRaTYMdPi6YvtAGqQkU7/Cw0Rcv8gWgS+eVsZxLIk0wyN4AS9pEtiFG8xW09
 LODum94THJbDaFwecQdsW1A7Sb1RzzZZuBXUgw2DR+B1PWTo1WZ8/gw11MxPDmgbSqTsFkDRXCG
 qKEF4llTQMF/0y2LpGigSDb9GJHBnLf1sMJhhjs10TqQpLNzP9flW4BRFuFKTQGKV03BvRj16pQ
 43Gi5GulIj8G+tI7QWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093

msm_iommu_probe() resets every context bank and runs a test translation
through context 0 to read back the PAR register, but by then it has only
prepared the IOMMU clocks, never enabled them. The register accesses
work only as long as the bootloader or another consumer happens to have
left the clocks running; with them gated the accesses fault or read back
garbage, and the bogus PAR value fails the probe.

The clocks used to be enabled around this sequence until the switch to
DT probing dropped the clk_prepare_enable() calls. Enable them for the
duration of the register setup, the same way the attach and map paths
do.

Fixes: 109bd48ea2e1 ("iommu/msm: Add DT adaptation")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index dce9aa5475a6..1c7c0c3ac70e 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -824,6 +824,10 @@ static int msm_iommu_probe(struct platform_device *pdev)
 	}
 	iommu->ncb = val;
 
+	ret = __enable_clocks(iommu);
+	if (ret)
+		return dev_err_probe(iommu->dev, ret, "could not enable clocks\n");
+
 	msm_iommu_reset(iommu->base, iommu->ncb);
 	SET_M(iommu->base, 0, 1);
 	SET_PAR(iommu->base, 0, 0);
@@ -833,6 +837,8 @@ static int msm_iommu_probe(struct platform_device *pdev)
 	SET_V2PCFG(iommu->base, 0, 0);
 	SET_M(iommu->base, 0, 0);
 
+	__disable_clocks(iommu);
+
 	if (!par) {
 		pr_err("Invalid PAR value detected\n");
 		return -ENODEV;

-- 
2.47.3

