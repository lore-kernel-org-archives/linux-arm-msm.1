Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092029;
	b=ij7cVcOBY6VQ//C8k0Ndp02D4LrHXX66uuwfqu1L2hWavJ3uCBie+Oz/zFmEDH9U1zja
	 Y+OWqXymhvAWWZsDYnquPO0TiiSkh7YzIWRNgW8m1vN+fgG50QQ776jxWEv7KYW/csXAL
	 tx+tdoaL3ZI4cmREwVvnaU8oCkAc6P5o9ebtK1TMLDDSEhp1FdIfWLdZQ9ib4n3nSewkv
	 Fo2/tfeD2Aq5PZRSDlEEFp3pzuEiDai10DArH1nA6+ApHNCbmsWGqgpjH0inaOLh9wptJ
	 xKxDH9FoqYzMHDex+aBGyutSC1/oKSFjT1XGZ5LHa334CTOkrpa7Wjk2XuRMYpYlkjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eMP1EtmVltseXOPwfq6uAEmDSD8UGzdfHgWGPE5XTe8=;
	b=dBZ02EDFA9RP+lhwupZM66FBcXxEzDrhi2bHAvW99ctuK5ZP2HTrDI4PW0O4YjI546gk
	 ZkGcKOWiRuRQJCruqAFmXc1m/ojQl7gJzvTdgHhwAuWSCCftejVNb8oTWrqLlPWt74mfc
	 cBJcuj3OLGe8UzxTuU9/wyrIi7wfD1Bg3oZt52PBVulNRSKLF3HvJ8jNwF3W6ZnwIwtkG
	 oXy9ZcmpiaHow9aug5UnE2XRSaVekAORT95OTG3qpj/hcf2fSASWOozA2bfdY4FLdlQvY
	 XXfEh7XT6aM8ge2IpqwRSuWzLp5vUw91BFYEZxZOyEMdyhlYlM97eCvcFse7bRRwZtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HRLDoTJj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W3Zf0+5n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA73F606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA73F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HRLDoTJj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W3Zf0+5n
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SMLw518963
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:00:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eMP1EtmVltseXOPwfq6uAEmDSD8UGzdfHgWGPE5XTe8=; b=HRLDoTJjvXvzwUj8
	mnZlzJbn1ArFgGyoN0oiQVmua3AfXO+fRj3RVweB6yimK3NbCEEbAIs5DnvIEskQ
	n5cG08pYp8lUmOUjTi870Uei5oSJALIAzcAN/J5YT0CE7vxe4KUJiWugZD/yL3EQ
	Vsb8L2RxslX+Ynh/RYDjOQ5LJ2Si9N4mhmvxJ4cvFTkQfRA4Lq2/wPCIDeHihqAk
	Q7gnOfiCN+Q68PB2ohatmBweTt2MIP8PtimTDO0NVHMgH0rjIyt/SOtnhgpxdyYz
	9BPit4kzW+vdFoGp+75E6VHVtB8gJler9hky6bmN3bXj2rvCiTTf1LgDM0IdUTSM
	C8OSfw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamsg6h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:00:27 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e1b177df04so1901631b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 22:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092027; x=1798696827; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eMP1EtmVltseXOPwfq6uAEmDSD8UGzdfHgWGPE5XTe8=;
        b=W3Zf0+5ny7DHSzUZLF2WNt0/HTIZQFuWePdUBqXTxRGMVLFP8cOtR5tfqG50rAf2b2
         MLN3KfTHcGQZ376MDhTSt96cNHegoFLdWiSo+jl25GjjBaLGVFv3IG9i42U16Z9OscVu
         Y6b/vqAJKAWJfhDt6RlH2vLEThXHV2bZjLDVXBpdPsBvXreNl007flIwStE0pKK4+yXf
         kXSZE8pJaaOLf3hY4LPh3goFATq/2gEtjhL4S6Q/0Gmnz3X+6FiB14zUsrGVKyjKXO0B
         jDM1lsusOVc1Otu/ZYMjliqxHhBZVoAjBAEsJWoxCJEtfVVQIFapu9Z/+u6cZHivcZ5k
         gMNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092027; x=1798696827;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMP1EtmVltseXOPwfq6uAEmDSD8UGzdfHgWGPE5XTe8=;
        b=f16sTMOpZfimbLYB6OOYMAFRGsBdZ5Su29aScNJgjp+5ZDXvJKm4J+4dCtyZKe/9R5
         M1wpMoMOjx+JyA/2k1E1UvZd1khSPmh39JN77jlwh+QiTy3ptTVTq0+n+5R7QpprBQdu
         43WZ/upxwc5OAP2nl4XoiT5AffjgBn91U1z8tG2iKmW8VcWS4dqceiXtQYUzLzTtoCFC
         ADrXfLc+D/QpP/kIMiF0GWdMzU7e9mXbvDW4H1h/YD6aLfmwtGKRHHnNWg3iSb3KHZDJ
         mdTEGDnp9hufQ54HV23WexpU5Vm60p3L4M/cEf+ydAfuZ19oGVYjGNUU85RjT7e/4YIW
         j5iA==
X-Forwarded-Encrypted: i=1; AL+hErHBeKMLHBX9PCAnbqedswTKGf+7Nse/2mJhdTdpfKwEN+uXyv8Rxj8batrNcAyAfyKS7WerEYZ9bUY7b0yW@vger.kernel.org
X-Gm-Message-State: AB4q+uGfomCX6CbXlfMG3WhhfIjflNHQNynXpJToM/vSQhfXDF3wbRyP
	oae7aq+eRot6xCIbswnDte4gk9JCnV2EMlvMpWugxHSQ/8kTe3/OiCiFx+CkiT6Emw2AFBQ/hU+
	dL3oMPQEVE/4qmVXqFx1Fsoou7vFE2S0QYvWVf6hmxKw6k55ThgayDU6MOaLc3iUGGi3r
X-Gm-Gg: AZFdTZeleTqVLfj8R1pcK42PUUflX5aSiSJW/9vZ9njeeRuUGzD/eofv98SX+H8r4tk
	2sw0AJuLBoxbR5W11yz8EcoF1RLczXM+WyF2xKYzTpCFD5B/eGYkcPe4ada3kokhDwHNKvLDVer
	72xlt3f6kd+SgCCsUAPL3/Xy9emoFuCSHi9rSx+r1UFD92zEXVLid46ws1aDnNO+7TcL7tJ3kuz
	LVm+uaes5dUAcDb/2imShzQYSTkNa1irT1bulCt1qz1OqTu6+f6pxpQIpnu8nVWfXCMdozNZng1
	IhImlysTi2lPn2fEKKzowkm4A6KOVaWrufUAkE7kUaXiVm1hM1yN8J1DNyOZp0ehQj14+RWs4nG
	r+1yMNjeiRuvJ04OKW1pAXeiieB/BQ03sbY+9YAIxQuZ0FuPxB1/bwyAgDBrcAUfiIeupMRFVab
	6WTZo7lMlHbSC6Kaw2apA=
X-Received: by 2002:a05:6a00:a244:b0:8e0:196e:9cbd with SMTP id d2e1a72fcca58-8f274d9e0cbmr5937602b3a.9.1798092026559;
        Wed, 23 Dec 2026 22:00:26 -0800 (PST)
X-Received: by 2002:a05:6a00:a244:b0:8e0:196e:9cbd with SMTP id d2e1a72fcca58-8f274d9e0cbmr5937531b3a.9.1798092025814;
        Wed, 23 Dec 2026 22:00:25 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:00:25 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:17 +0530
Subject: [PATCH v4 17/25] drm/msm/dcp: Integrate the DSI bridge with KMS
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-17-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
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
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=4750;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=3vrjms+4MdL6jOVOMUZML8gWO3XZ8D4F2Bzgtdl+p6c=;
 b=qfBO3cBiVrvRf9qwjSI3zKpqLM/7FcGRQXVNjGmsOXyeMdJz+njStz9DronR6JdGGUVWQtPVd
 BEsZe6UeSeVA01ipNFJjn0obYc47VtdBh5N1ImbZqjujV0dyaqW9y5c
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXwwAHABZSRTmL
 PPsSXVjQHVuKu2wHFee5xkdAVRTArHegN50Jw5immv9+7LT4ZafcRH2jJ7fqmVxtKrnjiswg7Pv
 5mO25vDJfBNb6+3O/LDK/4q997Z3iEs=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2cb4fb cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=_pBgebsfWxT5-yjw7VoA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: MBUphNLyaQVN2kTmB6Df8XaPmsYO8NIJ
X-Proofpoint-ORIG-GUID: MBUphNLyaQVN2kTmB6Df8XaPmsYO8NIJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX9uTmEdi4I0Eq
 hdYybSG2+qizUG7dT0vMW0vjTg27azU5D7w//nBenVdF/xUSCmF5pB2Gd3XfYjVcI85ojvOpwoE
 pKJnvpANqamvspFyPDPSLagcUlbIuDPQ1o0NFvX9npKEY1wJgdyT6FhlLZ4IZmQWJZn+B8vBvnp
 RDG/W4u06B0GSw+IKUf8vJ70z/8+aMGOkXwa8CNXJbRQ0vKM/kRU8u9VP98kkLnbqtA2Kns+Qat
 //Nw7ulwGN0xFR0/+KL3b3VQMCtVtSyuanG9gVM+n+aLyGuaRemVeB54ph54NGGujPeP/kvBCCA
 1ZJA8JKduFI0oVR/97dXLUWx3oGJJpuW1+C+1VF01CPJWUQNxaufGhTwEzp6e56gcUgKa8p4bxr
 5BsY6/T9wByyLKXNErkiIKwl3qvL3hEwvL5Srs81PW60yEHfyjrjvQrhwFJQoVxS1rqovxaPjKB
 +n2npzbzXlPRWT05UQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Connect the DCP DSI host and panel bridge to the DCP KMS
pipeline. Without bridge integration, DRM cannot create display
sessions, attach connectors, or run the bridge enable and disable
sequence for atomic commits.

Set up and tear down the bridge and CRTC relationship, pass panel
configuration through KMS, and connect bridge-backed display operations
to the DCP HFI commands.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_crtc.c    | 21 ++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c | 40 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h |  2 ++
 3 files changed, 63 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
index 8a03dca28037..07536e0cc428 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
@@ -24,6 +24,7 @@
 #include "dcp_drv.h"
 #include "dcp_hfi.h"
 #include "dcp_dpu_kms.h"
+#include "dcp_plane_state.h"
 
 #include "hfi/hfi_defs_display.h"
 #include "hfi/hfi_properties_display.h"
@@ -149,6 +150,12 @@ static void dcp_crtc_atomic_begin(struct drm_crtc *crtc,
 		return;
 	}
 
+	ret = dcp_dpu_kms_prepare_crtc_session(dcp_kms, crtc);
+	if (ret) {
+		cstate->hfi_error = ret;
+		return;
+	}
+
 	if (!dcp_crtc_get_session(crtc, &session_id)) {
 		cstate->hfi_error = -ENODEV;
 		return;
@@ -564,6 +571,9 @@ static int dcp_crtc_atomic_check(struct drm_crtc *crtc,
 		drm_atomic_get_new_crtc_state(state, crtc);
 	struct dcp_crtc_state *cstate = to_dcp_crtc_state(crtc_state);
 	u32 mixer_count;
+	struct drm_plane *plane;
+	const struct drm_plane_state *pstate;
+	bool needs_dirtyfb;
 	int ret;
 
 	drm_dbg_atomic(crtc->dev, "CRTC%u: atomic_check enable=%d active=%d mode=%s\n",
@@ -573,6 +583,8 @@ static int dcp_crtc_atomic_check(struct drm_crtc *crtc,
 	if (!crtc_state->enable || !crtc_state->active)
 		return 0;
 
+	needs_dirtyfb = dcp_dpu_kms_needs_dirtyfb(dcp_kms, crtc);
+
 	mixer_count = cstate->topology_mixer_count;
 	if (mixer_count < 1 || mixer_count > DCP_MAX_MIXERS) {
 		drm_dbg_atomic(crtc->dev,
@@ -595,6 +607,15 @@ static int dcp_crtc_atomic_check(struct drm_crtc *crtc,
 	}
 
 	dcp_crtc_aggregate_bw(crtc_state, true);
+	drm_atomic_crtc_state_for_each_plane_state(plane, pstate, crtc_state) {
+		struct dcp_plane_state *dcp_pstate;
+
+		if (!pstate->visible)
+			continue;
+
+		dcp_pstate = to_dcp_plane_state((struct drm_plane_state *)pstate);
+		dcp_pstate->needs_dirtyfb = needs_dirtyfb;
+	}
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
index 44b1c2200aee..61a4d8565359 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
@@ -7,6 +7,27 @@
 #include <drm/drm_crtc.h>
 
 #include "dcp_dpu_kms.h"
+#include "dcp_dsi_bridge.h"
+
+int dcp_dpu_kms_prepare_crtc_session(struct dcp_dpu_kms *dcp_kms,
+				     struct drm_crtc *crtc)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
+		struct dcp_dsi_bridge *bridge = dcp_kms->dsi_bridge[i];
+
+		if (!bridge)
+			continue;
+		if (dcp_dpu_kms_get_crtc(dcp_kms, bridge->fw_display_id) != crtc)
+			continue;
+
+		return dcp_dsi_bridge_prepare_session(bridge,
+						      &crtc->state->adjusted_mode);
+	}
+
+	return -ENODEV;
+}
 
 struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 				      u32 display_id)
@@ -19,3 +40,22 @@ struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 
 	return NULL;
 }
+
+bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *dcp_kms,
+			       struct drm_crtc *crtc)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
+		struct dcp_dsi_bridge *bridge = dcp_kms->dsi_bridge[i];
+
+		if (!bridge ||
+		    dcp_dpu_kms_get_crtc(dcp_kms, bridge->fw_display_id) != crtc)
+			continue;
+
+		return bridge->dsi_device &&
+			!(bridge->dsi_device->mode_flags & MIPI_DSI_MODE_VIDEO);
+	}
+
+	return false;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
index 528a90e71537..8d50039c5f67 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
@@ -45,6 +45,8 @@ struct dcp_dpu_kms {
 #define to_dcp_dpu_kms(x) container_of(x, struct dcp_dpu_kms, base)
 struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 				      u32 display_id);
+bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *dcp_kms,
+			       struct drm_crtc *crtc);
 int dcp_dpu_kms_prepare_crtc_session(struct dcp_dpu_kms *dcp_kms,
 				     struct drm_crtc *crtc);
 

-- 
2.43.0

