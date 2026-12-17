Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514553;
	b=ZVcj3nikcXFmM7GkBhnKQJGH4tTlFskUnhChH2W23qtrcbi+tHSempojDcLAtFCmJ8D0
	 kG+m78MpteiorvoAi3Z0g/Iex1pAjqaN/ApQTjh404UhPV5JwDm8fIWkIwcu2g+pAVbvc
	 C04zlTUt5jZ0qooowc2RfhIlsWCiQz/W/MXOkWhAy4FZFd+LLhnFUUVE+oPC2WtlRDZmh
	 42JkuedyrHZaZoTMv+gVWe/FlcrMvMMpfumfB+DnRQNVFVoio7EBwLdDWXRVuKlgM3O/7
	 uih+9WzbE2nNvWjQS7hpAyh56fXjqa+yH1a1yGkfGvAhLg0RlIrdyt60I/vgKpdmUsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ydTkryKyEMCJW5cB2DH1hbSp4S+qG3Z6HeOes08I9bw=;
	b=Ij0r1DHxYA8hMpY9p5aVTS1kxQ7EX+DfcksFw6ZCPzLFatKmBfX3NjMlF4YN57XfMQHH
	 atnbiJRKrnZEmWIXtMlCoFXlcJZ2n2zpV8P69x+nRpwpEm7HxDT9ORFraNHDwQdnplGoG
	 lW1OHJ4nAGTvqdF+Ta9uYIYEEnJZE/00v486UboZxNzzrFe2UBSnnRdofVXiN9XmEh+9R
	 G+iqqk7HlY43f9Zz0ztaWv+/7IA3+hv9abyvbM7jRCW3ShlzcAM4wV2t7RSdjmbd5hrjq
	 WolnXjfL/5xKjEUfXf8Mslt58h02tJeJxDm0tbxRABIGJchSjBJ9q+URRRIDnI3t6FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkGFdz3F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hf2ST3i6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF12606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkGFdz3F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hf2ST3i6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQdwM392465
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ydTkryKyEMCJW5cB2DH1hbSp4S+qG3Z6HeOes08I9bw=; b=pkGFdz3F2110x52s
	xSnKYonxoisvyb8M5PClAF2d6P1SMP8HNPNsfm2rkZXrA2ARGRrVq/5SxftyoFCm
	P92fsY4umXOLHpBoqlH/tvOpLpHTNjl+VdtywjJzVVmvEtIUInPRrMVQsjxCDEyV
	6Bkkf3rQXoqne5b53vxqLOd7Z2kmJxV5zSBX1iVm02YsxgSNrA0IpJi/XzeKpq+E
	fmrniLMD5m+6KKYx6q0ia+EK2y8G6irfXXdg/96eesbLkCabz1JLtqsAmJRXtz3y
	RDOGVqmSeHjw/+Qk8dnGLSxlKhUr1QKKn79Z2EVAwmn++1GbYvvsp5SQSuZF+UJx
	3gmWZA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrp3k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:35:52 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a37bdbae0so163057385a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514551; x=1798119351; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydTkryKyEMCJW5cB2DH1hbSp4S+qG3Z6HeOes08I9bw=;
        b=hf2ST3i6Gd7rPcz3xk3TVKwMsbDqdfbvf57tDDeLbYSWJn13OenblEUfahrcn05Eh/
         rCh22JgS9+d838/yBB2lhsGdSiwSu8iwA4yhJn2tyrCVQcvW8GVkad4DV32GxL2+BXq4
         ySe60aT2YuvpgzYTGWE+cbOg2ZUThNixx6/qWMhUKMXaJKtXs8RlH9Ba5PXTDTULtd1S
         tPiRkExYNs+6zDLEtZ5w6DttTmPnWq+ShMIYRktKZLI2XVg1Wgj13Xl5dvM0zz7DpM14
         jiWRRtlActoatVD2TL5hBzh0rZVUVrAJhmDGEChw2zPC+FB2nz77j1PG4fy//s7us+xL
         1IQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514551; x=1798119351;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ydTkryKyEMCJW5cB2DH1hbSp4S+qG3Z6HeOes08I9bw=;
        b=Y5XKOrdzcLWTGl39/rK/bhvDgsKoYidxOl43qqWUZtaaUIaElb4FR6XcGXe72rD/ry
         SZUGvTZADmkPVxMG84XD1s+I5Wet0CqlVGqzWMhoYWfBZmffiKT0PnMS+1XyZDAbepfr
         RlX39U0CXt4yR1DewpuUL1dYD4DEAvwMzSoOeQUsidu/HRU3c9UYlW14UvszbQwMchSW
         Uz3Ss/LDaVVTFz55xD1gxKqCbQZ0pI3fFvPyn/MLzpT4FehlXJxr0CLu3XERMTECk1SH
         Q6Y/Pb3Igwo6cPypsSx6BNcLUOUFGorGuU2uPPvr42FpkZKXdgtw2rkCmzj2sb1rTrY6
         g1gg==
X-Gm-Message-State: AB4q+uF3S9n3QGUCQ2pOaWbwn2lnKM0p/6ARqE3pGINk4cXhieKx6LBN
	L3bM6+z7jMGHbMk0CDKCz1QK6YH2Xv4BrVSSiK0N4zmdR0PPYRMjJqs1SwWu2crAphyXIMBaV8/
	+ajvi/etluNu8veHQ6MuMlT58zX1bx9YmzBjVVmSlFaL9BNHBXd5XThVurhEn6JlJtbo1
X-Gm-Gg: AZFdTZf+f540t5G+G4usMYDO0tIX9C12Nqz3Ei0zvmHZIyaIzGroz41mvcgRQBltL/Z
	N2BT21AOtjBPmnnNQm7/uvtQo6d3cIpP1kMAfS2cZxmBDCs7fyzZto4YX0GoDaGu/3JS+/R1kvr
	IkTfGLqMCFQJimKPQ3AyIW1JkwOi6Nl/wdbXEPqBgIe2M2Bd1w+vISvah85bMFQs2pvrKAFJDjL
	N9mx3p/GnMGr0u0tfhYvmAsiM6608q4PPPIEk++9G8mwaIdNk0wSE8rl6U3vDY9NTa3RT4pZ7dW
	UkDounR3/Exhwnk7528AdKIJuuTl2B/nA83nSILrekqgTgGj8fUaFpjQw1hcTON7Nh0NH/Z8DD8
	JazLykUJdfkcqlbCIiht82j4Bt7K6rSTPzLtbesvIah12Q5TRVdc638RacDj5/jguOkkBmVDCgZ
	0MBW5tfwPsynopbyOpuisxz1iOmRPVPHAvDblnPaEbUgRN/oaq8EfZiUEt3Sn5L6bTnkrKDk//
X-Received: by 2002:a05:620a:288b:b0:94a:d021:4201 with SMTP id af79cd13be357-94f11c101e0mr314442985a.27.1797514551172;
        Thu, 17 Dec 2026 05:35:51 -0800 (PST)
X-Received: by 2002:a05:620a:288b:b0:94a:d021:4201 with SMTP id af79cd13be357-94f11c101e0mr314435685a.27.1797514550538;
        Thu, 17 Dec 2026 05:35:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f22eesm1788357e87.27.2026.12.17.05.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:35:48 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 15:35:23 +0200
Subject: [PATCH 2/7] media: venus: add a bandwidth table for MSM8996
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
Message-Id: <20261217-fix-8996-venus-v1-2-f84dc98cad59@oss.qualcomm.com>
References: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
In-Reply-To: <20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2908;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EbEcB4kTFc0wOuyokgGOLnRqMTW5TKQDnD/ye5W4r/c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI+UuTOmEN2LHB4gV51vJOPttAgp2SaUeAxgQ9
 4kGR9mTcXyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayPlLgAKCRCLPIo+Aiko
 1V6ZB/9L7R2qPI9v78fFb/xFtgvVc2JGdaxu5vu0w+GF2pHB2dphSdOs7wXl5wp9z96RALdq0fi
 fRaYxyw0af59JTVDC3uwGg+fcKKUhr1HztGvS9UvY6WK0LZ4V4CksmrQisU0GRB07TPG6q50IHX
 LOAtCTZdRVX5Iw2EhMIE6nY4B3UYSe9iZ609HPjXp6g0NCl8ugL5oHPrbZRBXqW4yqGalDuwAGR
 O+ZYzg6znPdLTT8YpBJdDLXQznIHFcbK3/NpHHRQSMPOrDO3B0+Nttz6u4bsBlkr2FhrM+p9RrA
 cUL1I4eBpfeVjfKAwgIqypOI7ttirx2ER8NAJOkmiDzkYHIV
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX++8WpuW41M9j
 JhkosS2BDqK+FP8E/83yp9q8dS1P8HXl1uDatd1u0hj5iPKnAcKEeI2bebsfa9r6ctBv7FE8url
 9yGO6dknQhCixOSt6J57iDkKpnrBhVY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX7WDN0C/GKZAA
 JaxvWvQ3HwQ73Olfk66GLpPkav/KVUpNkfEdMXNDdmd7Fq/PrVcHHmchtVn99QyQ/kMqCCWanu2
 0dBWIvg8nRGhfQTCCpp1Q21+1CpemIEOfqAfVNFO05Gj2h0rpv0uqr42K/C+6HK0/FqplDVBRni
 fWpqWnH7tKudBcwDGZgL7XRp9XIHOfeZx01qlcM/gAt2uJrL6P9s0alYX4kyZ1EIGRkzScI7guZ
 zC9F8In0HuANy6W/mqqKhaVA/71UKFImmgbcFE2UpTbdtb1lsa2DbimAg1L/QTB82X3O6Bqgczj
 xO7hAa+5IY/ZhFufTzS9nIqdoajEfzL8N+Sdx78oKO9+B3ZWADP/idGAbRVoIPfnBsqwipjZaCc
 seRmNvxxDuHsrAJa/AS7UEohBcRzDHqTPfE/7gMjlqs/REIXx6XeqzSitNbCatPwOaXqd6E3BD0
 ipLNjx1eUqiq88NbRxg==
X-Proofpoint-GUID: 2V4QsIFNl9TnY3NilTcCBcJ-SSj4tfMF
X-Proofpoint-ORIG-GUID: 2V4QsIFNl9TnY3NilTcCBcJ-SSj4tfMF
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23e538 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=SgI9Mf51cyG_VQ7WTz0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

MSM8996 has no bandwidth table, so mbs_to_bw() never produces a value and
load_scale_bw() falls back to its kbps_to_icc(1000) floor for every load.
That floor is not merely low, it is a regression against the vote the
driver has already made: venus_runtime_resume() requests
kbps_to_icc(20000) and the first venus_pm_load_scale() of a session -
called from vdec_start_capture() just before decoding starts - drops the
"video-mem" path back to a twentieth of that, where it stays for the
whole session.  A 4096x2304 decode therefore runs with 1000 kbps voted.

Add a decoder bandwidth table.  The values were computed by running the
downstream msm-vidc-ddr dynamic bus governor
(drivers/media/platform/msm/vidc/governors/msm_vidc_dyn_gov.c from the
msm-3.18 vendor tree, which is the tree matching this SoC) over the
operating points below.  Two adjustments were made for upstream: the
model's hardcoded 512 kB of VMEM was set to zero, because upstream has no
VMEM driver for MSM8996 and so cannot offload reference traffic on-chip,
and the DPB/OPB split was described as the driver actually configures it
- a UBWC DPB with a linear OPB above 1920x1088 and a single linear buffer
below.  As a cross-check the same harness reproduces the 1920x1088 rows
of the existing sdm845 table to within 2%.

No encoder table is added: the governor's encoder model does not produce
usable numbers at 4K with the VMEM size set to zero, and an absent table
leaves encoding exactly as it behaves today.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ffd77236e367..ea2de71ebf8f 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -800,6 +800,13 @@ static const struct freq_tbl msm8996_freq_table[] = {
 	{  108000,  75000000 },	/* 720p @ 30 */
 };
 
+static const struct bw_tbl msm8996_bw_table_dec[] = {
+	{ 2073600, 5368000, 0, 6845000, 0 },	/* 4096x2160@60 */
+	{ 1036800, 2711000, 0, 3450000, 0 },	/* 4096x2160@30 */
+	{  489600, 1292000, 0, 1412000, 0 },	/* 1920x1088@60 */
+	{  244800,  658000, 0,  717000, 0 },	/* 1920x1088@30 */
+};
+
 static const struct reg_val msm8996_reg_preset[] = {
 	{ 0x80010, 0xffffffff },
 	{ 0x80018, 0x00001556 },
@@ -809,6 +816,8 @@ static const struct reg_val msm8996_reg_preset[] = {
 static const struct venus_resources msm8996_res = {
 	.freq_tbl = msm8996_freq_table,
 	.freq_tbl_size = ARRAY_SIZE(msm8996_freq_table),
+	.bw_tbl_dec = msm8996_bw_table_dec,
+	.bw_tbl_dec_size = ARRAY_SIZE(msm8996_bw_table_dec),
 	.reg_tbl = msm8996_reg_preset,
 	.reg_tbl_size = ARRAY_SIZE(msm8996_reg_preset),
 	.clks = {"core", "iface", "bus", "mbus" },

-- 
2.47.3

