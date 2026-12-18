Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598204;
	b=FDVX2s4uDFbIJhgZn+ogH/+lKIlktZ6NRh4G8H9FGwzx7oFE+l24mFGWKP/k+Q8SdqfU
	 z6wY7o99X4TKxWFQM9rjxI8DzT6szedKrh5ZchePv+CK++5aKBx+Lwsdr+d1HsobAdHIy
	 MrYYdphSFUeslzLtAEFnmzK6Op83mcCDx4sAiykGqaSINe7DTF00ePdhky5hT1Q2qLl2w
	 oL1X694jovHL33sHm2xX160QmLhG9Rl3/NV3p6Nvz35k6uOK3CW59TxPHMze3zRbwt3vo
	 A1ctsnyw1sSrUNlMBYdovzCL8jiqkFE7et/5kqalkMzxPQBl7E+ZHqQp+JRGS8Tpfog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598204;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wV5RplXRStZ8iTZjgIfVCtgNwZtaiSjdxPU9kVd2JgY=;
	b=TqUZoXewHwsfnm+uptu+Zky4XVRPSrOsIwYYNu2JSdMBc6Uf49PjZDjdLO9N8MJfp8ZV
	 PmaqxztVZhfjj+Ihl/aZ0dgejIZ/Z9jWW4A9wyRTx5URSgCWFJVtHs6FM/ADSBdFXnAxp
	 s62zaiW3RYAxpxwbGawUy2fXN1fqCul3aBLy7DkD0UaQqRs5wt1iBbEsfhWk9oKFsPD2U
	 tFz2mDYynybeo/KyZO+o/Q+ecli3VZEejd/9JWw4f3p8qY8Pbq6JMSxmnyVQWtMD6jnUB
	 zaCPvAmiNgNvwN+vm5DClgD2r9QXEmhajTIPCOezb5sIqP4j6sE3VJeJn6LyjZG5E9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KdXKKzYl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evXYj+u0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A671606A6A8
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A671606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KdXKKzYl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evXYj+u0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftcI3460877
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:49:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=wV5RplXRStZ8iTZjgIfVCt
	gNwZtaiSjdxPU9kVd2JgY=; b=KdXKKzYloabWdCcJteypHGSRIF31veNKubZgzd
	7UYag8Nu/ylvitEMge87nhyGSQnie08MCiDf2MhDn7zcoTsFpvYglgpGuoxwRelh
	G3KWTqlb6GPDTY3/OMIqszJfXl3dkTX5M7FQSXrrVqrFnZQNhyN2nTLno6jXK61B
	s67XNjPk++l1cFRngr5b18HZNqy4ltOKQeyXMdDNFBiqqUTqxetZBQK9oiyVYDyk
	GBmiY9hfhc0H5zBJz9P/qzhc8dAkkx4WiRZWyLk2YpNNQbSWDRsAr1srfGs97Sg+
	7j5RyqFRi8yX+uAL+Hr6c/SshvvxeHU1PszaQNHu9sWZakaQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9hfq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:49:51 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921d32919a3so52478846d6.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797598191; x=1798202991; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wV5RplXRStZ8iTZjgIfVCtgNwZtaiSjdxPU9kVd2JgY=;
        b=evXYj+u0nVW/7+jxbG0XEhwDFph87KFK4432NJClPMSz0z+onaTkPPsgj+Xx+OIRZq
         jaJVODuVJuaShZAzz2zKLcXeWWnxIXlXzhv159c4U8UjSu3NaA3JnXaR02i/b1cH/tJx
         IZL9TUie9BQ3arWDtdJjBBehcGuLf8uqc06nVzIsM8HWYX6dej6cV/ciHY06tpv4kaHu
         1Yq1J8A5eTim2LjlCfCLsPEQykmUilmHzbQCFwccsPuJUPzB4GQBuEG1Kql7sORPSF5C
         H+GwV73rD3DpY1Wk57meGi1UE09JxAdNtvUnaqIzbrBIhwoqqa+r9avjyC2OVXgMLY37
         WPpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598191; x=1798202991;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wV5RplXRStZ8iTZjgIfVCtgNwZtaiSjdxPU9kVd2JgY=;
        b=Laff+4xO6e+1iiVtTI6NScFzsqkCzyIuVBrcAcZkFcigHBujxYoZ0UxHZdkjtOsIFo
         e/FRA+i9hcL7x9We6HJ6/GczjzgRgUuokPPjfLQ2ZT1zc0vs1/OdKT3AytjKu3K/7ERd
         HbHAYGEYjVlH7SOr7mc4ZBqrQYsTTHN/zva8Es1t9Ovc6fUU/a76TLvj+Mh/rTtGkS9+
         i/DfpNTcxA0LgDJ23K/RR6pnm7ajDYYv3kADE8NSrG12xDdysife5+mb/tp4wc+5PW9Q
         R6NDIMaXvLc2a1Wu25qBDRRE58kFeKoJxnJTM9BmeKzggdOWNpVmkLwUhmZR3NRtxYNP
         Uvbg==
X-Forwarded-Encrypted: i=1; AL+hErGq1da+hcCkqkM7oWk2vXMBW/MVvdh/XQKbJahnF+RkdS2vGJCdyCshSeVH1O79h54gfU2v5rweKaVmp4cE@vger.kernel.org
X-Gm-Message-State: AB4q+uGL9EcpXcpXa1v3neZIpHCyjdXQHmOHy2524TgiQ4hAbLH0bc7Z
	SJ219MQVNH5UVCxyYybq57bkmi0Bw5CmpLPzV7I3yaaRJeUxJ9yNWOg1auFQH7/iarAVlZRYiLm
	Z3XHMEPfEMF/+E7CuNnEOM/YDSaTjmEg8Hy2EYnhqBIJY6s2jmaozXAjjwYqkpD47RnrZ
X-Gm-Gg: AZFdTZeWXs+nPnzuaqKocwFA9E3dRR6tQwRpUhrFkvDMf6MDpnFPQbelvvYBknfZT+I
	Y8dS3pBoku086CdD6nYGeWxnkf9dwaXkVI9qM/sxqyY2iCj9jAVnW3KSxOMtnfjUd5SH77TIJA2
	llUeGqmZyD/HRZmTb82NETPigkIbukR2fIHROeJssOMQYx2L3AovjS4Y2KrFyvFsz815JFtVb78
	tq2HDwEYRpWFSrAU5t0CESlqPWWrpblYZ6Fef7P/dFbMfI/x4cCHvc+npj/fZoy5L4MLq1RjEVS
	F7Lo7UgRu8KjV0sKacPgclL2BwJqarcRnHdVitU4fQMNWehnrh21aVohNKwZrR14c6nZ+HsqgLe
	49TVvEXHgDgN8PCPUMRcwdvHEntTrpwi+RfmZ91jfUc+/i+ENYcGzg9YS+4gvtJ08X6g99gIge+
	WOY2SOHGvjfqIZqlTnmGDNdx86G4MkAdR89nzdscVGRJGraAv+IeMvsQRLBwoTYKUNRMFKXzWM
X-Received: by 2002:a05:6214:524a:b0:921:dadc:90cf with SMTP id 6a1803df08f44-9245335f46emr98491516d6.13.1797598191061;
        Fri, 18 Dec 2026 04:49:51 -0800 (PST)
X-Received: by 2002:a05:6214:524a:b0:921:dadc:90cf with SMTP id 6a1803df08f44-9245335f46emr98490996d6.13.1797598190468;
        Fri, 18 Dec 2026 04:49:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2637sm2410605e87.26.2026.12.18.04.49.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:49:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] media: venus: fix stale deferred buffers and add
 G_PARM to the decoder
Date: Fri, 18 Dec 2026 14:49:41 +0200
Message-Id: <20261218-venus-g-parm-v1-0-17d9e7dda228@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOUrJWsC/yXMQQqDMBBG4avIrB1IUinaqxQXqf7VEUwloyKId
 zfV5bd4bydFFCi9sp0iVlH5hQSbZ9T0PnRgaZPJGfe0zpa8IizKHU8+jgxvXFlUsN48KCVTxFe
 2a/eub+vyGdDM/wcdxwlJUHwFcAAAAA==
X-Change-ID: 20261218-venus-g-parm-ea02849e1a03
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1125;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wtL9ajKY1CvdjBZNG19s3zSPiUNauK4UIh3yQ3w8l9U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJSvoB0qRja0nqfMWsZ9NevlI1GOvjR8kK+lIe
 NaqnHKjNoKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUr6AAKCRCLPIo+Aiko
 1RrUB/4p+cobN1PgkA6bjgFe7QuHsN4qxfJku9nHFCkRDgtNi2Bm47BTofGv04Jzz570KOEn1gR
 AB9wLrwbomNxqSiXrpi1XZ5gmhPW80ZXp/4i5dhXZK/5KVCX9XfrRzGCxnS+0HBeMd1vCjP6StD
 6yyjh3X26NCMD4QDYws9/5Xgd/kNq0s8hjvjMzsJBF/EZNHt6mk9QWRITrf/MVcEkS4ehKXr8AM
 WGswdam60SM+qzlu0cQA1bhkWUEg7kubesHffSVrIf03IY4KP4lr/jmVnO7WpxfUhe3FoAUvVOX
 xEweFwAnEUEmc8odODSCiaGrgxF9XCrYA3vMGOZgpRYBh6wK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: FCIwlHy5V2KqSTCTDpcdQ7kvRz23EyTs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX8dx344IxV81G
 2G9LnGX3HzRPONkl/RFoWhTHe/xKCnrbNbBzxUR7p8giK59EgtT6oPAwALNs/5qVsflV4HKZU2Z
 7v3JcxWvK9R8wShNKSrMmdsLd5qMhik=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX7OTJTLasKc43
 4Nwj94c7br5c2dmmsSKcwN0SgDDuLhU8eXeaUqFC06fLiWwbW+GXMe8UT8R+OAZlEPK+xS9ltV2
 JdlPaj2IPuBcJZ3071gsDcHp77HNNaFHD4JO9uoV2BaGW8BgN42K4gBxlfOA97QlHUIC6JllTBJ
 EnAJTyDK5AMfKmXnRI6+yJMgEahWhrSX2TVLkSMK6AjcCe7qZHS1VoRVrD2dGhqLC7xUYpzDKxh
 1A/tgj/WDl2DAAHKbQSt/YJvypRtPFor642QhSn3EEY6sRQ9Ly1IaKq7hPbgtetJjfMz4O/3n3a
 NbfCo0XkwkPxAwVhvBDBlIsJp6Fov1hvCaqNPho7sn9Ry3BT3xbIzCVXjk6Zuz8KrdfUj/+5hs8
 9u8uZ3F0V8VFDps9qXAzFCK/Ug3Nim/NoToBWacqJofA3jLVrCNddbM/tMGgw5IuB3o15Zfp79E
 PR52e5wwNR0450IIZ2Q==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b252bef cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=YzWdbir7Nyllv7gvJjIA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: FCIwlHy5V2KqSTCTDpcdQ7kvRz23EyTs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050

Two venus decoder fixes found while running the fluster conformance
suites on db410c, db820c and sc7180. Neither depends on the other.

Stopping a stream leaves the buffers whose processing was deferred on a
list, and the deferred work later hands them back to vb2 a second time:
a vb2 WARNING, or an oops once the buffers have been freed. Conformance
runs start and stop many short streams, which makes this likely.

The decoder implements VIDIOC_S_PARM but not VIDIOC_G_PARM, so GStreamer
never passes it the stream frame rate, and every stream is clocked as if
it ran at 30 fps.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      media: venus: drop deferred buffers when streaming stops
      media: venus: vdec: implement VIDIOC_G_PARM

 drivers/media/platform/qcom/venus/helpers.c |  2 ++
 drivers/media/platform/qcom/venus/vdec.c    | 18 ++++++++++++++++++
 2 files changed, 20 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-venus-g-parm-ea02849e1a03

Best regards,
--  
With best wishes
Dmitry

