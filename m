Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701611;
	b=M3g3NujxV71pvbh+dtku6gwvsdbBTyhb4i4HIgA92xSuToLS8uY1Pn3Z8cewyz9C6jzJ
	 a6ljrV3cHuPW7AIzEOw2V2iy1Dos+Nl5gQudPM++7LFZ/q+AEvboVOYoHG8J4x7zaL5Yr
	 FW+DmSdOFQzG1T/LAyBXgQZMMo36r6jET5kC+4Sm99jqRhfPx9vCQbZc/hgrd5fcTjuif
	 2EYi5lusmm5Slkj422I7uKXRWDHP0xTzvP45gxUw4rLIq/sFYqIl5TfBwj7rgrs8gYk2V
	 nOxR72t/J2RxS5LEa06ph2QPOD5JPDlW2AN1rYwpXtkSPogUxLvYaAZTZxvpK976P9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
	b=DzSYdAZmX5pmPCnjIPYb+bI4jevr4ebcuMdy5BLUPWnQD8nNkc6knEGXgXo4MZyDZ+Yu
	 B/wELeR6cAJbQRFSxoK4HZBpYAGX/dIU5QOL9nLTBynjTzs5kxN3qy1MxK4akxMiN7iMp
	 /IcB4JnzW+lQktg4IxlH1ha6IRwM1zRjUhm+OttjVbdvAP7wZc9IXqI9PNGYPv6SoL7lK
	 ayopDA9hh3CdCh62gGUHDJzlqK03IhZ9hUP1fiWciTumor5al7N1IpdRPdPLr3oXtESsL
	 SaC9XXzG8Fml8Wz9u7+c7nBk17QgGHAS2iuc81coNWtBzUmoDrUmDDD+4YqI/WR+0ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqTk6VeU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TmPzsdYO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11B9606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 03:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11B9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqTk6VeU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TmPzsdYO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDSo2344776
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 03:46:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=; b=ZqTk6VeU3+hIia0I
	ro4hxrhBQUGQiFZU2GGTFY04D+S2O/Y2PwcJ3nl0CXIRjwfCEeu3dh2cbZvUmBVD
	XiGol0jjQnxO9qL9gLRlLip1b/j9ZPvMYfMLa5TgNg7LVS1oNN/yjsSmgME35FP/
	dDxfkYFQyzWJRtKDE8/1XYrIfd+SWNnMCMSeon2WDPJ0QCkMBjqtk6K3Vp4KAVqN
	IXrs17rZteoTEeosvpR5sJ6hO4NoK2unlumsohRIIUW791mS3PcU9HaseCP/cXT+
	bZ0VwUo4c6VDQioYs7gqpPabTm2D5H6zrpQ5VKXzphjs6M9taEn47qF/7rMqDVFf
	EdXYbQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf43s4s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:46:50 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so57643715ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 19:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701610; x=1797306410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
        b=TmPzsdYOHWkGfP3WaKe5hQRE0dm04uVZY5a3g/eEZCIo1JMbKwDgOPMHT5bLMsEImR
         1dJ2KXwloO0gD9Wwvk/x/rqzslbxyEwsQiMnhwGjwDauMLn2sgih9aBS6nbcrFpqOcxI
         iHc+hN9yIaRLreXL+mi40RBI/GLoWSpa6Q9rWaaWXMYuAUHwGjjVGcl3qs04iC4o4wVW
         jTeDc7uTcaRB4OaaMJSSlTFrlstVN6D/rTTVXN68Q/US7UTImyJM5/UuqsrQm5Eo8uO3
         8NTD4fmvfM3jyp8w8Ji3oFeWLVLSYZQElUOxe3Cp3srXxZrhZ7b7vsO2q86XqNWCiIO7
         XheQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701610; x=1797306410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
        b=Yd7tNwLKUC28yOmU/K56yJyQoo+k8wmVlqVl42YTx32zbWVcyCrvHUUsOqc18atYAE
         tFt3c45r7e0fVlmCfG0XjzggF8P/Hrv0GUDeC1jxLFALpssWGHoeZuvcNotlfOkMpecy
         fp6s700pds5wp5TwE8vEGYvolOes8TJfFdDnYgGl2YLnayTRIAKhZ3Yj3yKyEn1ahiG5
         XskuMScYMeiPS00XhIZW14NFAdNgixUrwUMT55R3KExuhq/pGu9ouqrddbvam3Nw1w6z
         t2FIq+qEaT8al8wCX3uLu4PmypTwlGFFPZ75DG3UxB/RGF6pHJexoe4Muor6CyPavdah
         xKpg==
X-Forwarded-Encrypted: i=1; AL+hErGSHA41nIf3FZi8cIJoWvNbOx6KD9U21vFuE5SmcWk+p8fj/70UXkOkqQ0Mrm6X2Y+AP4ikjz0NwZYhvlPn@vger.kernel.org
X-Gm-Message-State: AB4q+uHmwgh+AGYo7dxPlu5WjQYCcLyw+DY4ns+Ndrp+aPmjpP9HM11b
	1nvBZDQ7L6/YIU/sSfvedJwhsAkYBqjnwyzJsfsQIdALa7PKCCt/voDn2H/3iZO+n0b880HYzIc
	nICeLQrgBqrf31k+aLGMn4t1ZP9phNtsI9Z26/Mb57/DNYp+nW5WfSip1yqVn5H+8lRaw
X-Gm-Gg: AZFdTZfawSyMuy3UVdLU4cgPEBmXnM1UkM9GsJaLNTKv4xDg9vR+kC0lmmcRBpKaPSW
	Jy2mv3z0OJXGZ6Le6VsEx/8V2k9PSxunMkpQ8Dj3YQo2rJzqMsBwdyz/wmTNPOVY/aI50l8tvxc
	5rrLaIZzILDQmg9V/ayWWNjyfsY2FoVSRNR5HnZtjV00cZmiNJOSv67b0bH2hpAdZiwe9kzJmCs
	ckaf4PjPilVeElMLURtsIQACz9EKREzblKWXr/PxYwjW05erReg1wOvIsgmeMfCGdakY+IHa3gr
	0Q30YHKGTXsXuwETEW+kOFp9ZKhA6Jh1jkhMlimz0sD9ule7IkDz4w5Xmv61UA1KK4gqUBy9kig
	Up0amODa2/41toSSv5qYBF5dpOoea7eTcR7LmlILladk8R1u5GdJgcacPcjVIWojbF/jqzmFVGh
	vto/kU
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr155253975ad.46.1796701609634;
        Mon, 07 Dec 2026 19:46:49 -0800 (PST)
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr155253785ad.46.1796701609220;
        Mon, 07 Dec 2026 19:46:49 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:48 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:56 +0530
Subject: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: qf1OUY0OY0dUDVNkVYM8HTv5hWoAe9_P
X-Proofpoint-GUID: qf1OUY0OY0dUDVNkVYM8HTv5hWoAe9_P
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b177daa cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=32r6SAiQXB6oHuvut_cA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX/psYGHgeELyF
 WfmGEp3HJ7p8Hm3YSPYQcO5GBd4BVq/wPdH62BB92ya12cX7It241SYAMIAbUy+Fsrm3YxDvOCA
 USISi7YcQJot6PQ58Wcy6RcveVJoQvI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX2ynrBceb9gUq
 Fwva+plnyqb28/a9/FYLbfbOt1mJyOtIkj03+BJJs6BgcwbZTLkkElI62PSd1uX23qoYoMKDcOD
 jp9uIdB+IDqW7NmegyeSJyYcE7Oa6ALxijlONMN1JJj6AU4JmHsHdNgVWm6n0tDeuF5/kAlgdPa
 j1BaTBokni03zgY1PgEMyjrb29ErfaJMNVTIlOkmLa8AFe9H5+uD4AjrQn/wc744bNiXUlT5P4Z
 pT6vHTRkDk/9Ftm8DGGmK62kWQPIEjSPlt8xWdsXXChGGIEHM7nFUiu9HdBqr1R4aI5q5JTyOOB
 j1Uhoq/NnSPWjvo9Rxbwit67uzW2A2iQjcVBIHju9A4P/ZKsWV62HYVVMk0hJMZRPnUTOw1wlpH
 Vyp2RPjaG7PilW9phLEPVc8w8mUL2lCn/1v8l2TBlKbwnHISZyLFMaOqbahbUQP1b06Atx8wlHJ
 AI+EHC3CkjXryvvYmJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014

From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
allow the USB consumer drivers to keep the GDSC ON based on the
requirement in USB host mode.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/negcc-nord.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.c
index 0e33737475d98f1c37853a5e234831d03dd50aec..78b5f551d61d7f8a5d363adb1f364135ffe1b3bf 100644
--- a/drivers/clk/qcom/negcc-nord.c
+++ b/drivers/clk/qcom/negcc-nord.c
@@ -1711,6 +1711,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb20_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1723,6 +1724,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1735,6 +1737,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_sec_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1747,6 +1750,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1759,6 +1763,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_sec_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

-- 
2.56.1

