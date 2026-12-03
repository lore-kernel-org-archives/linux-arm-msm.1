Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300573;
	b=kaKw+AI2ah0z21J97lstwbcUMOUIazv1jPpcOMY+M3ZKdNpLHAAqkdE0gJaWdwRJ6pus
	 2JBVjL6xr4vjhrA+MUJpjcQIl7q0CaKuhfMZqy2in24Ev2xEpBgWxfadn42N4djIxlpM4
	 3QYZRsdXS6sMAvdPVZfBKnsrligxwgUVItJsu3ggarLdbx86HjKf3UNtjY6XYvtzsa4z+
	 JsWLCx2nlCDLRjKko/PMuPUXT29dy9Jwf2Yt+AUl14vGQad8dhBeoT7hLzbye14itf3H7
	 gfIILrwQqa/SDl76E5K1fEHXWmUSKH/sWJ7a3hh7jVpfpcr4tDcQzIw6xVqQQRKLQMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=;
	b=p+WryfzaWXantnalla1iY2MGH8yfB+/EkN786VRllp2ZVKw0zqbb21Zpudf04+8uXAsI
	 OsReSLOCbqIXNsgy6vENinVruOiMh1M1zZ2Cxha+hMvPcvLr6GMHjDDqs37xkffJ/P102
	 3IXRbIbHr/Z/xlutX+drBIS4zqf1qnEydxq/oQ3f4VIdSw374kXumJWXjIqMo+zMMfx2Y
	 /SO60IJqX6axJv6bsRHUvfwXX+Jf90rVgNZdX2wWe6vEwNQYmyejZH64pdD/rNngHWrmx
	 5SOy2i+03V0Mt96MH5IxJmM8QAOg36gP1hv3IG90WEgXp6dg7xXqYVOTQUgUDGYlqsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q54bgsZ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jWjmFng1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCFC606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FCFC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q54bgsZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jWjmFng1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGVXD192064
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:22:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=; b=Q54bgsZ7davPWWkD
	d2xLswtMKik3ACmJX0tNJQC5Jr93WsK3sN/dmRuOyAaIji68/QMF9FEKYwiOfeeg
	RkXv0cBea++Cr3S4YKNPMjPTRPPasO2eSmvW12sUoCw2AezWLZbie5gkBd2Cdj57
	MqwcrmJIybA91C4iWJMhu49oKMipkl05Vs2UtXpt+zwFHqlntrKXz1RRxMCL7UlW
	uzmT/QfBurBFdwgXxkgWiLRgiovImobJ0TvBtJlLNF8ZxmiFbs5UqL98tSOMDO+b
	89i/3u2Srx72rNsEkmhlc1znCvaltIbDP8ZKLTAXDFHdmhHXuASUJYniun3F3GG9
	ow8Wig==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6cnrjdw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:22:51 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so18129147a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300571; x=1796905371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=;
        b=jWjmFng1c4coSE5vK2WUfXWrTFKSZpmfUHLBG6Teb7jG6jriXHIXC3y3TXFAAXV/v3
         Zjd3EwNkapjr55a5TRyCT3Yx+jsT7aprqUINwIZPCO1jZkvmNpnyoHVBqzRY346Pov6i
         Tg5fWePpQjDTY4gvsP5Km04wCN8ulDUto7We19T6hDJh/FG4OIEQOfBRT9XBM7jF2W0p
         ZG2MszYRWQtXsTD0Awi4KGQRyx1DAmpLaY9S4v+NbQ0cPzmQ4pVfRYnM+JHd5Y3V0Z/d
         vpvTyI6xqgGZ0BhGu7GrZXm2Hl8uhbURjukEUbmmXiRvjKbl7LTXoR6rar7muQD6CW/r
         X3BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300571; x=1796905371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=;
        b=jCP93ULs1Fdgwt0VEz3UtoRPmXPp9UCq1hZIP9OwF9v+FB1lkcC2aDK5T1cd8Y+1Z2
         zw85iHBNMQ2/8usGG76ITJ94Ecxj30sjXEMit2TzHV+PBj+ljFAOcpdbvrX0ZzaXCckR
         VeWZlAf+4OTxRnDWvF5yy2Pv3SQZ+xBC2VTUSzjhbPVJplo9hxfy8ExX86PdYII0GEGO
         cGLjpp1isXKVm6FXJ2gv9SRHSa6lzGhvyNimmfMKG0HQ3hIj+UconoT6wmL4IysymL60
         zaMCKToP0AjOmJIgZ0PzteHc9oqRH8f4xgJCdbe2HIj+PwJk71Ln5b8rmPCCsM5Dl+xH
         9K4g==
X-Forwarded-Encrypted: i=1; AL+hErFT8D+G+6qdE0LK29pgByIWKVRRWk1DnszBY6njobCkAV3Kn8tlQYjCJPDResDjfvJ2T7nWeVjQzbV/s+CC@vger.kernel.org
X-Gm-Message-State: APuU4Z/RXdhtt74E8cqpAOeQWAar4JZMa3aLXWXYHZy0kC3c/YKhEwEL
	JI7+H3C7KrJXeLfgRz8c/HQQZWXssbOuxrEW5byKeeV563RtLIQO3roJeAJBcSy/tGr67kTzJie
	mXcOk+LeC+bSTvT4swcuLpwPCmPyNbcZMDMDnmmXwW5dCWPNJLIzbP+6mdO0MQGltoQeK
X-Gm-Gg: AZFdTZe0KjjhTySKwSr65X4JwvKkgeSnFp+8mOt6zUmDQ+aUMpg31YBZ5bS4cxfNqmu
	WD3MrKceNpQx+v3/GOKJXjqRj5ttAxZIzeoWkvEgHo4+oh8smF27Lg/dWsTCBbizZyqEGVsycDp
	LuMGDKHXpOz4qH4qWlHlarVE0L3sXwGUUmDzN6ACvoeCT6cXKnnd1JVpyROGWtEp8zVTZxKZ3av
	2GnaO9pBb/9Iu8fYAd5uJDOu1aJB7KDjGadTTfo+/rriKhFEwqhvP078+6cm4MICbZTyHMT2RVa
	0BLQ+cIU3wIBpska4LoMKpJ5yAYvmRUZPbGVL0GsGKCQi6JvgkXzqo8f+VNLYlVQqvZI9wvZ8zn
	Ju6Es8svRvN7I0EMrJTm9gk6tDN1apu9UpxWeomeerAMW72SFdOy54uGYNs8xsn/1pUbxbdcHTt
	GCi35pKw==
X-Received: by 2002:a17:90b:4d10:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b41c852d1dmr45560116a91.5.1796300571038;
        Thu, 03 Dec 2026 04:22:51 -0800 (PST)
X-Received: by 2002:a17:90b:4d10:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b41c852d1dmr45560090a91.5.1796300570546;
        Thu, 03 Dec 2026 04:22:50 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:22:50 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:22 +0530
Subject: [PATCH v3 1/6] soc: qcom: ice: Fix clock unwind behaviour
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-1-86f79ce468b5@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: 8rzA08mBXbBzzAgOpA84RLgoeiJZ3KZf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX5Q3apLTsGpv+
 q8FH4C7I3zIb/+V59X+h0D4Bf+ObujOurxh2nb1UJwk9Ua1pm+20Yp1Eusj59hgiIwy/B3XOhNu
 B7kqtLKLj3d5SXob56wA8/8sGGbj7i8=
X-Authority-Analysis: v=2.4 cv=drBOmFg4 c=1 sm=1 tr=0 ts=6b115f1c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=ctY5mSvDS7tt1LxwiYMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX/vFlOmcv9twv
 supGdkl8dWs4GueL9TKJ5Ab1U+fXVAcY0b25gRuOLp0GX5dR9Y7nRhBJ7PmRiNDno91t0P9NCMj
 fb/02TvjhV+o7VaTDcU2r3nE4CrcOwCUJ0yFbhsc+plFaGu1cN7/qq3dSBS00k/DtbVH4zjkDP/
 hPU5h5QLOeWaBCIvWnI6DCrjmSgKJMtifOvVdb/bBWKlrcHmq7I/uxKxE3aso2VorOBbCO76LgK
 sqXchkBRzEIAag73uT7/GKrnOG3H3JPwbiIR5G9wS+MUDUUaYzwm2If+xkS7y6eAJkwzPnL8yi1
 eaoH9HqUetjKbu7/0F0QNYsgUdvLfYKeIaNOkHj7tZBIVyC4MAXhXmty+Pp4rOY6iZa4AgpwYx8
 y9jqi8ojPIenp56jfxUCA2oLxePp7UczTNqdB6qdvJElmQDPbeC0WIPM6zd82umihnJ+5moxWYK
 aGkpuQsB5fhratvyEeg==
X-Proofpoint-GUID: 8rzA08mBXbBzzAgOpA84RLgoeiJZ3KZf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 malwarescore=0 bulkscore=0 spamscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

If enabling the optional "iface" clock fails after the "core" clock has
already been enabled, the core clock is left prepared and enabled which
is wrong.

Disable the core clock on the iface clock failure path to keep clock
prepare/enable count in balance.

Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clock for ICE")
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index f9ac45505908..65114fd76f77 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -324,6 +324,7 @@ int qcom_ice_resume(struct qcom_ice *ice)
 	err = clk_prepare_enable(ice->iface_clk);
 	if (err) {
 		dev_err(dev, "Failed to enable iface clock: %d\n", err);
+		clk_disable_unprepare(ice->core_clk);
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);

-- 
2.34.1

