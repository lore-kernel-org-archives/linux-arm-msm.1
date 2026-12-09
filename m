Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826146;
	b=UIid7lfJUkm+oYwkfZHnUeskzhuDno7qEyW+sboFRT5cGMAvzFB/hvqyxnC6Vmt7ygAF
	 FoV8K3uzemsoOX2LbTciPOL0L3HQV37uvYa/pViS9Ep6vkeHIJ3t4wf8ADf3G8BAYqn4o
	 2virTU5eB7JfphuDvEjCMxxhVNUzelzITJQBmHmhNslYl7pV7O7fDTqgcbuYxBhQ90IjJ
	 wyk+kyelp/GsshaMk9qzNgaS6p1xI5qYQqqqGlt8W/wCH7ccKsWdJuyX2mLduqGZ2z+fZ
	 qLnDLoJh+6BEzjrpr6V0l/tKeQLknMx6uYkLgHQCZ65pGl7dvQ/+eu100neFnvtFoMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826146;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1M/TgPOk59wdWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=;
	b=FOEZUSR+Sak444afHua1W6qQ/meNEwn5YisBQw5HDLhu3eutwwbkRq+DzjEYOgYEb9fw
	 Y5GMrrSneFADeOmiwO4YeJq6RIubwGp7DIhhyj/4IsLDq+gxg7EBaIipoeaq6K6cprbUY
	 YZMCp+Bus0gMHDvp6MutvofUzEITFYXuAyC+tP7ls5geNdA7cO4uqhMmSVnkPniFKJoMB
	 A0peyo4g3MXv9tMsB07GgWkA42ud3GQv5+KLGtnIjNEAW4NKzaXacolsGwN2R9Vl73DzD
	 X7Du1IBJrV4zkMZ+6Z+PUgpzONA9zVNuEn1z1BEamkNINaagEYodZnDzQxRR50VhGAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M4bGcbid;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAvzxAfI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD21606A68C
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD21606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M4bGcbid;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAvzxAfI
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASREp3665745
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:22:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1M/TgPOk59w
	dWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=; b=M4bGcbidDFHDblJVDnf9V4usqrc
	ZhXVxMVqZ4XJQ6y+SPmzPBIaYBcosUlNqDzldAkE/tEDcoA67v4786WIDplS9weW
	hTi7n/ZcT7VO3N2iPTkmtZxlaJbHuDWSNYAcZKefgnYFAkSmjpwQXJMkYCna11kA
	x3A13oJVO/ulgoWQNFQ9X9C5S6XCJsn4/xWduTtfEfRLAD9GxPSDQPtmRw+AvL0d
	YWZX/dpGHzu4YbBrWw7W9zECHxOrTJ3UQ5xNF30NfxXIBJCAEXElROtFD8B/uNC0
	rS1GHSIh1jUrwyjTi2ddrHyNDBblePQHkJnYNEYAQ0QKYUMDzHy7e84cnNA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab0pb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:22:24 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so803754b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826143; x=1797430943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1M/TgPOk59wdWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=;
        b=dAvzxAfI33YkiNKd3CEsQOtKiNosek8HoNta1f/QD++F4AZgLbBNozSfJrDh87+gbV
         tSJADODrSxbUv5ANZi7bxziULCi4EDSSi+q8KBE+zrYPQc7/rjTqJ9kDClVdf+nnTg/Q
         I06d+1C3GvmfWeriRD9HcLs1DGiY+042JK6c8KLBKV6UWT6qpdVMoaQ2UpvA9RRhf+lW
         RWUgT7jfD8HXryMbWFbrmwxE7cJDrG1lp03SeHT9fLyE/ykOtXgdqAQGSLsjSqX9BdAc
         S3tuQYp5rCxX8H6xbqw24qaD+irqd3Lh7sAEltykAC4YF1z8snUN+fV0LxaTQM1K7OqF
         luqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826143; x=1797430943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1M/TgPOk59wdWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=;
        b=VwxvW/6cK5PbaPSLJpIjD6o2t2BOijLL/DbozdHpjS8njTLlaPYfmyRmGjtr4Q1wCA
         uGUFqX8+Tm0I+mcWpmE1KGw0xVaF3zVJNpbhLiS4zu1gJ1N52FXRTtpM5mVmG6nagsn+
         zgaFcsNZJoIjS4BBEdJ9LH0SzsMPapEg5m+osoY7MPYbSGyuyuQTxPQvMU0lY8KVXs+z
         IIcPCUdRDr1CqbK/qucI5u1N8+8T4g2voc/Z9clPA4w/ni5OmNJR2qUIuKtmrr1Z0Y2M
         5aSkuaeJeHS9ZIX8r8Xe13Yety+WN3/O2qYSSFLmDbV5e5LmYG+gLN+/8IOh+FQdzz4a
         cHJA==
X-Forwarded-Encrypted: i=1; AL+hErEVvqWCpj8kv9Ez8T02Dc6qHwy6Orp7FecO1dftWTA6BooXrJ3mutMDHlCxvc+kfU5+Os+t0OKPy8Ngkh0c@vger.kernel.org
X-Gm-Message-State: AB4q+uFxXC9/YsIigsyQgY3SDNB/Hwq72goY1lH7+jzb7kWM4RKhX6Cm
	cqjl156JAvy0wUq9+tHeWkGnimGTFzka+b6mEVMtP03/jzhee5E5Tcm0QZrcRQJ6GhYS7am8r8V
	vHfASeEG3hZZjWg00Jud2+koeOoSPc2y+3viKETL6j6F4JW7g/egez+R+H/UCmTKYwRL9
X-Gm-Gg: AZFdTZdJLwGY9nAHNxp/JYdYWI2bE5QCQe6G7L8792I+7oSI+nkGVrM718XlG6+Ryyw
	saShPeNB3arcIC7cy4mjsy4eafvG3PDdaJbhAcF1mRG2XwBWK6LaD02i0ztuBp9Bhf1Umfi1dY2
	r1sQ5bEOerJpBuKHM6dqR8ElmyWHJeRwRMJh77/CJCsooFIM+GoxK1zs1G4/jjDpDrCnNVwXvRO
	c0k9fOY3IcdW5kjmdDoysonwMDbEyh2qkLlFBQXOSnhXrclVwC8jXMoxTe0TnrzuE8LeZgT8ULa
	XzcsNnDhB5AI3B9mszV+Cylr4ahdDy4k+mWRT1u9Ls7RnuPIQgrMxcYNGcPtdCDNTsSCDWATvwt
	VgTFgHaghRGaxtp67YYW7DO3SQ18/APyZ47b6lKJEF9TcNoICuG7b8IdL+pCYmw0zVh885Hztuq
	56J3/GrA==
X-Received: by 2002:a17:902:cf03:b0:2ef:ed25:5150 with SMTP id d9443c01a7336-2f42c43e294mr35074845ad.26.1796826143158;
        Wed, 09 Dec 2026 06:22:23 -0800 (PST)
X-Received: by 2002:a17:902:cf03:b0:2ef:ed25:5150 with SMTP id d9443c01a7336-2f42c43e294mr35074465ad.26.1796826142729;
        Wed, 09 Dec 2026 06:22:22 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:22 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 5/7] usb: dwc3: qcom: Assert controller reset on remove and probe failure
Date: Wed,  9 Dec 2026 19:51:50 +0530
Message-Id: <20261209142152.3389756-6-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196420 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=SipdNjeEsZ0rhQ0KXr4A:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: YtTGPC5A8Bci5YSI3_M0s9_Qm_hjy_dQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX9VI4jPu3Zxsi
 +dvfZRQt68gkLA9PtwSZq7rZ9YnT1LKb2+gPxx3i0QkoDUy93mGGoNu/EUoEm8TnRBHwaxZq2pu
 Nv+fs2iaYJ0p3niyq3b7JW9Irl4NFH4PbE5x6W7AE1Z4xRaGCUGNWYCcLySzmPIvfPYdTfA63qz
 Iah95BvczNOQZ8rplCBxzzd27U5VWSSSYvn/fEWIU4QzQgUP9Atq7np67B2i5cZG/uNRINZ4Q6m
 fqXuKvS69QtvesbUE5xSaznJsVhnt49xBHkE799//OSVr4RGiD9bHpMyZJWmp71eGYcAjqIJ9T0
 FALWGADas73L6SZ0XGrt3l6vXn5QwJS8uF4aWSt7Sai+lRq5mEA8FSgeZyTKNLbmyGkjEBVfJOl
 3lBZg2ZzgqLxqYUqRn5meotntS2u6baNkPLlHDxY37RETbMbaaAfgvdjroPqTZmfeaCgcio/l3X
 A3ORFv4qnGORpn6VF9Q==
X-Proofpoint-GUID: YtTGPC5A8Bci5YSI3_M0s9_Qm_hjy_dQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX+q04F6CU/Na/
 RhC4lJPJbMgIdkvvOBuaHv1zRNb9KFfxM2KNks6POtgSHbYcyt14kq1z+2yTQb51RojsaYvjOuE
 tjRciVn3prcTucOyRbbeyegSUdI/Wz8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

The controller is taken out of reset at probe, but nothing puts it back
into reset when the driver is removed or when probe fails after that
point. The controller is left running when its clocks are gated, and a
later bind starts from whatever state it was left in.

Assert the reset before disabling the clocks on remove and on the probe
error path, so the controller is held in reset while unused.

Co-developed-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Signed-off-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index f718460936ab..7ce007085e68 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -876,6 +876,7 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 remove_core:
 	dwc3_core_remove(&qcom->dwc);
 clk_disable:
+	reset_control_assert(qcom->resets);
 	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
 
 	return ret;
@@ -890,6 +891,7 @@ static void dwc3_qcom_remove(struct platform_device *pdev)
 		return;
 
 	dwc3_core_remove(&qcom->dwc);
+	reset_control_assert(qcom->resets);
 	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
 	dwc3_qcom_interconnect_exit(qcom);
 
-- 
2.34.1

