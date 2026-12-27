Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402611;
	b=AWsOany0VtB8c51G0Skez3MN0vf5+EDfGRcLZNQv17504C8RUCq4I2ckK00amP+esobk
	 xUPRrAkqJuWOFt4p9dikOi5oJP/bwGsVCBpttvh4h5d0SkAXKw2mjD29Lu+Ef1ebEFU+7
	 R/+C6DxRfrzPmSUW+p1Atr9S2++YbL1I8lDxNqL4ufNsCm7TzMUie4OOngzlg8cHxzQFk
	 lX5Il6MVBh0bFwSSLm09JkDVNsY2CLNrcJd6uRhBRWpnwbBEpN/sRp4Lt0svO/RmlQwGB
	 Ps20ghtoBzLS/uAIimUAesr1X23fysiFPZPKQbc3tIe7AWc1tT4w+axVlVSyAWAaxwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FqlgXMTvnCCBdvxMOEx2MCq5D1+Co6qgMJx3127S6kM=;
	b=wro6L9GyBB2bOM1aGirbjNCh62+tuSk7UujvsqErMNAKo6clyg0wX5nOtlAsSn8kn6G2
	 Ub/YwHvDSVWTiZ8b/gVS9gF3muFNM3K2WJQ1rcL9f3ZY4eKtvQuFfaYRibsImYZlgMMQy
	 vuoWpau7416EeRFeAgNXzuxcTvbDTwrR2ndQOrPSGGfNZ3LKQKW7Y/mYxG6QO8Wk4+hi8
	 M1xLi6aKsMfsycsH9ZDCW5SIPydN+OtvI3PvZe8TvTAUQCOyOnnvLcmtZMlbz1wk4KBab
	 4+90kdteS/JGq1oey+sZ5pOobFM3IFwb0rqQ+09lUAcMGvaQFn223VoYzwCL2UjRrPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTNGqywi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IBJM4mCO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D05606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 20:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D05606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTNGqywi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IBJM4mCO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK21C43248782
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 20:16:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FqlgXMTvnCCBdvxMOEx2MCq5D1+Co6qgMJx3127S6kM=; b=TTNGqywiOJTOEYPI
	rGXg4a1wltuQDucQ5IJVeTfDEJEvzWgCpa9E0bPFC/r5d9sBQiKc5E3xrC387yUX
	pUzAkSwqqvfTGduqQk9TrRj79ale5Snwbl5fLv5oWbZvDSy4POQlMZL1K6Q+6RBs
	HNcJ9d+D8ybdv55aPdWMb+xmmk77TdR2cS2Ve4jFK7PPWflM4Zy65eXdvG+GBqOp
	0Agc88olJkw78z4gFA6kOusyXGFudIgDvSWHljx5JHPhC6/qq5g2wYr4vb1mcRNK
	LmmGgykB2f0GSPF/FDq65T1kdgUC10a1xjEJJ6TeHqQ2vf21nEhknykjmv3HoEF5
	snO57w==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjty65-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 20:16:50 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9267cf59cb3so11173026d6.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 12:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798402610; x=1799007410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqlgXMTvnCCBdvxMOEx2MCq5D1+Co6qgMJx3127S6kM=;
        b=IBJM4mCOKuMMlMy2PX95fqVnFKPl9gO6nxUd21fS7vDihaftIU9IHp3XxthXhqbir0
         r9+qempe/YeoQeeBPWF3j/dy+3mgiySHuSKSxNCZzYRTwai9d5DVHTQfIsWMZA9klcxW
         A+3YOmqWSRXrH2RTP+ZmnKZpo8XHrOy7kyCDG7YNasj0VUzd8Wzi6VO7aZjILp/CnzBk
         b8vuUfkYwxjUlVmTAclfXiBX3bOXYo2upqYhMkAx6ixdQUrXCfXciT1qR0YlcPQS5uHz
         FrqFYMgPYSYqH6KESM8/6zXScnOpWeWrQja0rGss9SdIv2Xt9ADF/K9pES/sZY42y8gv
         41qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402610; x=1799007410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqlgXMTvnCCBdvxMOEx2MCq5D1+Co6qgMJx3127S6kM=;
        b=Ka5wvHhqSW9YSHUJJMSjnW757XZI16Kw6GoV+PmVMOYE2YcUKo4iXcdH7cS69qGiCD
         1u/ZArXqfG1HoAyX+n25B33aJyZ9Lmm0umvdCM5SCsgleKPVYQ47f/aeQHM2WR3BJjVB
         /4DUY0CDsk19OhFntnb1tYuo6AOY+H2JnWQPE2AVoOTSR3ZUkaSUnDXIPsO/QLcZaHe/
         N9t95tAj69w7fYcdc65mFm04GRgVKz/FGLaXURqtX8X1D3Icm9gKcBlg9D2ZbOWOJmqm
         Gs/HExJ0sL5IYjKAXAhf+1cEoCQJtf9EjyEcQtBZ8qLF/dHGPOd3yAl9PlVWbX47gsrF
         /uVw==
X-Gm-Message-State: AB4q+uHPzdS3fM2hY6fZRoXCaiDWrwgwEuwhpKTGIYMD4++TaiHrB2KK
	lmlEs24n7htSXAF+VrBiV90UQftVaOc3F2IPwueRezMYPjmUp2NTTrzfqgc4eSlsAlDPWtxA1G9
	Nzs08s9Vr5J15If/1vRNbnpWMvIQZLMnqEI8GNYABjV993p82PtyaZ1/A6+j+25t7W+b8
X-Gm-Gg: AZFdTZd6rTZErsruQnNYGKD4lTS+cs5IrryCcgmqrWn4b+pSHlkIitNhLBkpkWVj+v4
	jm99V6Lbujlu0V/tUsxQx6GNfiOa/6lJ3uHSPTqV32wu+UfsgHZdr7wdcpPyqj3sj3pUvcCqoNN
	XgSrhED8i7LwRUKdOw/Fl01mCrDeV7O97fUHGSik676OqJxl0fsC8/tNrjYEoc5BVPs8JVRvokX
	w852u5ly9ZzqBgKBQd6AFWxDLsCY11HAmQjx5Rw+MNO0ifxrRD/yGferiCtgD++ZZISXgiW0GtQ
	780W58xkNfFixNFf9PpU9vBmxl76xJM4wy2GBJU+3ILmGt3gKDNMEeqc797uVX/QFq0uT2FFVQN
	JE3WscN7GXgXuRpDkfKruhbWjKgWKEkFetZjdwYVNabOEnd1Ki8T77OAZ9zWIP9N0bBjq/DXhiX
	L7LBi3Aclv/rfvLnWTeDpdskQ9LigYkFFi0w7z1SO+00TXQDY5cjqOwfe85WsWeivKJN+tz4zg
X-Received: by 2002:a05:6214:850c:10b0:926:87e3:d7a5 with SMTP id 6a1803df08f44-92687e3dd87mr3910276d6.1.1798402609549;
        Sun, 27 Dec 2026 12:16:49 -0800 (PST)
X-Received: by 2002:a05:6214:850c:10b0:926:87e3:d7a5 with SMTP id 6a1803df08f44-92687e3dd87mr3910076d6.1.1798402609124;
        Sun, 27 Dec 2026 12:16:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d413680fsm1989992e87.52.2026.12.27.12.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:16:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 22:16:34 +0200
Subject: [PATCH 1/2] arm64: dts: qcom: sm8450-hdk: keep the RF front-end
 supply enabled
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
Message-Id: <20261227-sm8450-hdk-l7e-v1-1-1fd1383ecbf8@oss.qualcomm.com>
References: <20261227-sm8450-hdk-l7e-v1-0-1fd1383ecbf8@oss.qualcomm.com>
In-Reply-To: <20261227-sm8450-hdk-l7e-v1-0-1fd1383ecbf8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ath11k@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1146;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3h6Iu5waGTVVAvsWVmYpnbhbk0Y0IwW7b6hsfiFXV/8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMXIovLfg2klrV9xV/iY9WegrTD/P287lyZ7nk
 dMmSrljTeyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFyKAAKCRCLPIo+Aiko
 1eXrB/4u6DOR5dx6OtpyX+MaPOqwiQanIc3W2lKNggrm2UxuzP3raXmYsI64LRa7f1IK+uPhFot
 xIV+6tWcPUDNuy/DIuvH0wdMTpuyicoT37B9FvVzxPsojuxO35j8Kek5Nrhb7DuKRzlDvXBH3Fk
 uJHdSdJ4P0CCZV7LPzDVkEYWCywRoujNqLUKXtcsQftHKRMTLcYNeO33uOy7D8Q4Rs+1i2LcdVn
 B4S4cZo3Speqx2FY4gGm17FxlUirCtrwVvVgZMlHnQUXQY2OE0ksKBse3aWfOzxtiOFe/Xnxfmh
 OjWjliLrBAkzeTVpayHVSzwBn7CrEr5Q0kxVEYSL8E/1kpTj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX+/B9RwcxOqf7
 gPOUgDgnpkuClqyni3n9wnEsQ0oDHukpZA1JcmTx5CA29H8xzYGcAuKamrPyPCgsEVrDLrL8fqU
 yp4DFmqjW8xXPZYWoBQaPTCf8cArCMQ=
X-Proofpoint-ORIG-GUID: ZU9upVDFLuJCqImjzAyOeOxIRaPifhN3
X-Proofpoint-GUID: ZU9upVDFLuJCqImjzAyOeOxIRaPifhN3
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b317232 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=rbhnMeo_GO00hDvckuIA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX+I5BG3BlOO3n
 7UZ4QndDMems0sZFdzZMTYy9GkazWjrYx8Sz1l7jaiF624hvDkTci3AxSJ0l+NQACRFEdkDQeFu
 pwhQNArk5r5DvQquSUo4RJM59LGMn2rp/qFsOxxAEoDrMPgl+jseLxUd9KYQ+U9Jfp6+vZFj5hr
 egkjMY/RF3uxCqL2+3se7mG9s/DXHPuXPYRwQtRivvt7rktH9oiNuceSwdcKiJ51hHxPJGoxQgw
 seI4eHuAwuN52fRNvfcPKYHgewuUCQzErrszRhi+cuJAXmVKPLUmw0kRxSAVPXBD43nl+2I5N4H
 3bK9UtgIV/l5qRCE8+kAwFZ7jiRb4wwVvKb9obZn8mWjgkbiVL0E+I4s5qZ6FCkt1pV5VPEve2H
 YkZgOHlhcl+1X0GNSPELb2oBdzGTN7eJJu4CCAPKl8DJTZphX7Uii3DyH8M0CPVBM5tzu1JDnYs
 P2KJYAshGXnVNWT9+3w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270080

The WiFi RF front-end on the SM8450 HDK (QXM1075) is powered from L7E.
Nothing in the DT uses this regulator, so it is left off, reducing the
received signal in the 2.4 GHz band by about 50 dB.

There is no way to describe the front-end in DT, so keep the regulator
always on.

Fixes: fe79fbce6efd ("arm64: dts: qcom: sm8450-hdk: model the PMU of the on-board wcn6855")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8450-hdk.dts | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8450-hdk.dts b/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
index be0b209ee4f6..16050140a320 100644
--- a/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
@@ -637,6 +637,13 @@ vreg_l7e_2p8: ldo7 {
 			regulator-name = "vreg_l7e_2p8";
 			regulator-min-microvolt = <2800000>;
 			regulator-max-microvolt = <2800000>;
+
+			/*
+			 * This is used by the RF front-end for which there is
+			 * no way to represent it in DT (yet?).
+			 */
+			regulator-boot-on;
+			regulator-always-on;
 		};
 	};
 };

-- 
2.47.3

